From: "osahene" <osahene@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Weasyprint dependency 'gobject-2.0-0' installation error on Railway
Date: Wed, 07 Aug 2024 16:25:34 +0000
Message-ID: <333024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333024
X-GitHub-Login: osahene
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I have setup the weasyprint in my dockerfile. I am running it on Railway. Per the documentation, I have added all the necessary packages. Yet, when I run the project, I am getting an error
```
  File "/root/.nix-profile/lib/python3.11/importlib/__init__.py", line 126, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 1204, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1176, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1147, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 690, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 940, in exec_module
  File "<frozen importlib._bootstrap>", line 241, in _call_with_frames_removed
  File "/app/payments/urls.py", line 2, in <module>
    from .views import  (
  File "/app/payments/views.py", line 23, in <module>
    from weasyprint import HTML
  File "/opt/venv/lib/python3.11/site-packages/weasyprint/__init__.py", line 419, in <module>
    from .css import preprocess_stylesheet  # noqa: I001, E402
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/opt/venv/lib/python3.11/site-packages/weasyprint/css/__init__.py", line 28, in <module>
    from .computed_values import COMPUTER_FUNCTIONS
  File "/opt/venv/lib/python3.11/site-packages/weasyprint/css/computed_values.py", line 9, in <module>
    from ..text.ffi import ffi, pango, units_to_double
  File "/opt/venv/lib/python3.11/site-packages/weasyprint/text/ffi.py", line 431, in <module>
    gobject = _dlopen(
              ^^^^^^^^
  File "/opt/venv/lib/python3.11/site-packages/weasyprint/text/ffi.py", line 420, in _dlopen
    return ffi.dlopen(names[0])  # pragma: no cover
           ^^^^^^^^^^^^^^^^^^^^
  File "/opt/venv/lib/python3.11/site-packages/cffi/api.py", line 150, in dlopen
    lib, function_cache = _make_ffi_library(self, name, flags)
                          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/opt/venv/lib/python3.11/site-packages/cffi/api.py", line 832, in _make_ffi_library
    backendlib = _load_backend_lib(backend, libname, flags)
                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/opt/venv/lib/python3.11/site-packages/cffi/api.py", line 827, in _load_backend_lib
    raise OSError(msg)
OSError: cannot load library 'gobject-2.0-0': gobject-2.0-0: cannot open shared object file: No such file or directory.  Additionally, ctypes.util.find_library() did not manage to locate a library called 'gobject-2.0-0'
```
### Steps To Reproduce
Steps to reproduce the behavior:
I installed the weasyprint with the recommended packages as stated in the their documentation. Here is the dockerfile code
```
FROM python:3.11-slim-bullseye AS BASE

WORKDIR /app

ENV PIP_DEFAULT_TIMEOUT=100 \
    PYTHONUNBUFFERED=1 \
    PYTHONDONTWRITEBYTECODE=1 \
    PIP_DISABLE_PIP_VERSION_CHECK=1 \
    PIP_NO_CACHE_DIR=1

RUN apt-get update && apt-get install -y \
    python3-pip \
    python3-brotli \
    build-essential \
    apt-get autoremove -y && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/* 

RUN apt install weasyprint

RUN apt install python3-pip \
     libpango-1.0-0 \ 
     libpangoft2-1.0-0 \
      libharfbuzz-subset0

# Set environment variables
ENV LD_LIBRARY_PATH=/usr/lib:/usr/local/lib:/usr/lib/x86_64-linux-gnu:$LD_LIBRARY_PATH

COPY . /app

RUN  pip install -r requirements.txt --no-cache-dir --compile

RUN apt-get -y purge gcc libc-dev python3-dev

COPY --chown=python:python ./ /app


RUN mkdir -p staticfiles && \
    chown -R python:python staticfiles

# Copy the WSGI entry point
RUN chmod +x /app/deployment/server-entrypoint.sh && \
    chmod +x /app/deployment/worker-entrypoint.sh


EXPOSE 8000
CMD [ "/app/deployment/server-entrypoint.sh" ]
```
### Expected behavior
It is supposed to run without the error

---
GitHub: https://github.com/NixOS/nixpkgs/issues/333024
