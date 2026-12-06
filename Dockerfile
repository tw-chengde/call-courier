# 官方映像（Ubuntu 26.04 / Python 3.14）已內建 Chromium 與系統套件，
# 但不含 playwright Python 套件，要自己安裝；版本需與映像標籤、pyproject.toml 一致
FROM mcr.microsoft.com/playwright/python:v1.65.3-resolute

# Ubuntu 26.04 基底映像內建的 Pebble 服務管理程式（Go 編譯）用不到，
# 刪掉以避免弱點掃描回報 Go 工具鏈的 CVE（如 CVE-2026-97040）
RUN rm -f /usr/bin/pebble

WORKDIR /app
RUN pip install --no-cache-dir playwright==1.65.3
COPY main.py .

CMD ["python", "main.py"]
