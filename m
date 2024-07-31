From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [python-updates] major updates, python 3.12 as default - 2024-06-19
Date: Wed, 31 Jul 2024 10:13:57 +0000
Message-ID: <320924.c2260163670@nixpkgs.nixlore.dev>
In-Reply-To: <320924@nixpkgs.nixlore.dev>
References: <320924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320924#issuecomment-2260163670
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this is breaking `open-webui`:
```
opentelemetry-instrumentation-asgi>            ^^^^^^^^^^^
opentelemetry-instrumentation-asgi> AttributeError: 'ApplicationCommunicator' object has no attribute 'future'
opentelemetry-instrumentation-asgi> sys:1: RuntimeWarning: coroutine 'OpenTelemetryMiddleware.__call__' was never awaited
opentelemetry-instrumentation-asgi> RuntimeWarning: Enable tracemalloc to get the object allocation traceback
editline>   CCLD     fileman
opentelemetry-instrumentation-asgi> /nix/store/1r32fki5z5ivgaikgh8pq0r6vz3b0jpj-stdenv-linux/setup: line 1655: pop_var_context: head of shell_variables not a function context
error: builder for '/nix/store/big6ki0b4a3yzhjcq1d9j10hlsywfyb8-python3.12-opentelemetry-instrumentation-asgi-0.46b0.drv' failed with exit code 1;
       last 50 log lines:
       >
       > instrumentation/opentelemetry-instrumentation-asgi/tests/test_asgi_middleware.py::TestAsgiAttributes::test_collect_target_attribute_fastapi_mounted
       > instrumentation/opentelemetry-instrumentation-asgi/tests/test_asgi_middleware.py::TestAsgiAttributes::test_request_attributes
       >   /nix/store/fpyc2jjhp59fjd2vmks7kih8421zsmqc-python3.12-pytest-8.2.2/lib/python3.12/site-packages/_pytest/unraisableexception.py:80: PytestUnraisableExceptionWarning: Exception ignored in: <function ApplicationCommunicator.__del__ at 0x7ffff5c23c40>
       >
       >   Traceback (most recent call last):
       >     File "/nix/store/g1wfp82pn8w93ijzirndj9a9k7wnirh0-python3.12-asgiref-3.8.1/lib/python3.12/site-packages/asgiref/testing.py", line 58, in __del__
       >       self.stop(exceptions=False)
       >     File "/nix/store/g1wfp82pn8w93ijzirndj9a9k7wnirh0-python3.12-asgiref-3.8.1/lib/python3.12/site-packages/asgiref/testing.py", line 49, in stop
       >       if not self.future.done():
       >              ^^^^^^^^^^^
       >   AttributeError: 'ApplicationCommunicator' object has no attribute 'future'
       >
       >     warnings.warn(pytest.PytestUnraisableExceptionWarning(msg))
       >
       > ../../../../nix/store/fpyc2jjhp59fjd2vmks7kih8421zsmqc-python3.12-pytest-8.2.2/lib/python3.12/site-packages/_pytest/cacheprovider.py:479
       >   /nix/store/fpyc2jjhp59fjd2vmks7kih8421zsmqc-python3.12-pytest-8.2.2/lib/python3.12/site-packages/_pytest/cacheprovider.py:479: PytestCacheWarning: could not create cache path /build/source/.pytest_cache/v/cache/nodeids: [Errno 13] Permission denied: '/build/source/pytest-cache-files-3m7r74o9'
       >     config.cache.set("cache/nodeids", sorted(self.cached_nodeids))
       >
       > ../../../../nix/store/fpyc2jjhp59fjd2vmks7kih8421zsmqc-python3.12-pytest-8.2.2/lib/python3.12/site-packages/_pytest/cacheprovider.py:431
       >   /nix/store/fpyc2jjhp59fjd2vmks7kih8421zsmqc-python3.12-pytest-8.2.2/lib/python3.12/site-packages/_pytest/cacheprovider.py:431: PytestCacheWarning: could not create cache path /build/source/.pytest_cache/v/cache/lastfailed: [Errno 13] Permission denied: '/build/source/pytest-cache-files-34y0ljx2'
       >     config.cache.set("cache/lastfailed", self.lastfailed)
       >
       > ../../../../nix/store/fpyc2jjhp59fjd2vmks7kih8421zsmqc-python3.12-pytest-8.2.2/lib/python3.12/site-packages/_pytest/stepwise.py:57
       >   /nix/store/fpyc2jjhp59fjd2vmks7kih8421zsmqc-python3.12-pytest-8.2.2/lib/python3.12/site-packages/_pytest/stepwise.py:57: PytestCacheWarning: could not create cache path /build/source/.pytest_cache/v/cache/stepwise: [Errno 13] Permission denied: '/build/source/pytest-cache-files-76nlnag_'
       >     session.config.cache.set(STEPWISE_CACHE_DIR, [])
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > ================== 43 failed, 17 passed, 7 warnings in 4.94s ===================
       > Exception ignored in: <function ApplicationCommunicator.__del__ at 0x7ffff5c23c40>
       > Traceback (most recent call last):
       >   File "/nix/store/g1wfp82pn8w93ijzirndj9a9k7wnirh0-python3.12-asgiref-3.8.1/lib/python3.12/site-packages/asgiref/testing.py", line 58, in __del__
       >     self.stop(exceptions=False)
       >   File "/nix/store/g1wfp82pn8w93ijzirndj9a9k7wnirh0-python3.12-asgiref-3.8.1/lib/python3.12/site-packages/asgiref/testing.py", line 49, in stop
       >     if not self.future.done():
       >            ^^^^^^^^^^^
       > AttributeError: 'ApplicationCommunicator' object has no attribute 'future'
       > sys:1: RuntimeWarning: coroutine 'TestWrappedApplication.test_mark_span_internal_in_presence_of_span_from_other_framework.<locals>.wrapped_app' was never awaited
       > RuntimeWarning: Enable tracemalloc to get the object allocation traceback
       > Exception ignored in: <function ApplicationCommunicator.__del__ at 0x7ffff5c23c40>
       > Traceback (most recent call last):
       >   File "/nix/store/g1wfp82pn8w93ijzirndj9a9k7wnirh0-python3.12-asgiref-3.8.1/lib/python3.12/site-packages/asgiref/testing.py", line 58, in __del__
       >     self.stop(exceptions=False)
       >   File "/nix/store/g1wfp82pn8w93ijzirndj9a9k7wnirh0-python3.12-asgiref-3.8.1/lib/python3.12/site-packages/asgiref/testing.py", line 49, in stop
       >     if not self.future.done():
       >            ^^^^^^^^^^^
       > AttributeError: 'ApplicationCommunicator' object has no attribute 'future'
       > sys:1: RuntimeWarning: coroutine 'OpenTelemetryMiddleware.__call__' was never awaited
       > RuntimeWarning: Enable tracemalloc to get the object allocation traceback
       > /nix/store/1r32fki5z5ivgaikgh8pq0r6vz3b0jpj-stdenv-linux/setup: line 1655: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/big6ki0b4a3yzhjcq1d9j10hlsywfyb8-python3.12-opentelemetry-instrumentation-asgi-0.46b0.drv'.
error: 1 dependencies of derivation '/nix/store/wqhy8j7xwraawqyazpir0d29smwjiy2c-python3.12-opentelemetry-instrumentation-fastapi-0.46b0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/518d0a3j460rpmf4q4l7qd4lvjmbvfsw-python3.12-chromadb-0.5.3.drv' failed to build
error: 1 dependencies of derivation '/nix/store/zc44cincfd66v9gkdxl9c71178f5ah1m-open-webui-0.3.10.drv' failed to build
error: 1 dependencies of derivation '/nix/store/38wfa76x5flcbvjfk7jir3va4gp5qz7r-unit-open-webui.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/8imfjv7dp6lgrzsanisga3d6zycp0gf4-system-units.drv' failed to build
error: 1 dependencies of derivation '/nix/store/i4j21ijs2svp0lrhxkqhac0xs9mw8wp5-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/80blbvzckq8pxx5kvrk2n1dp3pvfaqwi-nixos-system-nixos-24.11.20240728.52ec9ac.drv' failed to build
┏━ 1 Errors: 
 ⋮ 
┃        >   AttributeError: 'ApplicationCommunicator' object has no attribute 'future'
┃        >
┃        >     warnings.warn(pytest.PytestUnraisableExceptionWarning(msg))
┃        >
┃        > ../../../../nix/store/fpyc2jjhp59fjd2vmks7kih8421zsmqc-python3.12-pytest-8.2.2/lib/python3.12/site-packages/_pytest/cacheprovider.py:479
┃        >   /nix/store/fpyc2jjhp59fjd2vmks7kih8421zsmqc-python3.12-pytest-8.2.2/lib/python3.12/site-packages/_pytest/cacheprovider.py:479: PytestCacheWarning: could not create cache path /build/source/.pytest_cache/v/cache/nodeids: [Errno 13] Permission denied: '/build/source/pytest-cache-files-3m7r74o9'
┃        >     config.cache.set("cache/nodeids", sorted(self.cached_nodeids))
┃        >
┃        > ../../../../nix/store/fpyc2jjhp59fjd2vmks7kih8421zsmqc-python3.12-pytest-8.2.2/lib/python3.12/site-packages/_pytest/cacheprovider.py:431
┃        >   /nix/store/fpyc2jjhp59fjd2vmks7kih8421zsmqc-python3.12-pytest-8.2.2/lib/python3.12/site-packages/_pytest/cacheprovider.py:431: PytestCacheWarning: could not create cache path /build/source/.pytest_cache/v/cache/lastfailed: [Errno 13] Permission denied: '/build/source/pytest-cache-files-34y0ljx2'
┃        >     config.cache.set("cache/lastfailed", self.lastfailed)
┃        >
┃        > ../../../../nix/store/fpyc2jjhp59fjd2vmks7kih8421zsmqc-python3.12-pytest-8.2.2/lib/python3.12/site-packages/_pytest/stepwise.py:57
┃        >   /nix/store/fpyc2jjhp59fjd2vmks7kih8421zsmqc-python3.12-pytest-8.2.2/lib/python3.12/site-packages/_pytest/stepwise.py:57: PytestCacheWarning: could not create cache path /build/source/.pytest_cache/v/cache/stepwise: [Errno 13] Permission denied: '/build/source/pytest-cache-files-76nlnag_'
┃        >     session.config.cache.set(STEPWISE_CACHE_DIR, [])
┃        >
┃        > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
┃        > ================== 43 failed, 17 passed, 7 warnings in 4.94s ===================
┃        > Exception ignored in: <function ApplicationCommunicator.__del__ at 0x7ffff5c23c40>
┃        > Traceback (most recent call last):
┃        >   File "/nix/store/g1wfp82pn8w93ijzirndj9a9k7wnirh0-python3.12-asgiref-3.8.1/lib/python3.12/site-packages/asgiref/testing.py", line 58, in __del__
┃        >     self.stop(exceptions=False)
┃        >   File "/nix/store/g1wfp82pn8w93ijzirndj9a9k7wnirh0-python3.12-asgiref-3.8.1/lib/python3.12/site-packages/asgiref/testing.py", line 49, in stop
┃        >     if not self.future.done():
┃        >            ^^^^^^^^^^^
┃        > AttributeError: 'ApplicationCommunicator' object has no attribute 'future'
┃        > sys:1: RuntimeWarning: coroutine 'TestWrappedApplication.test_mark_span_internal_in_presence_of_span_from_other_framework.<locals>.wrapped_app' was never awaited
┃        > RuntimeWarning: Enable tracemalloc to get the object allocation traceback
┃        > Exception ignored in: <function ApplicationCommunicator.__del__ at 0x7ffff5c23c40>
┃        > Traceback (most recent call last):
┃        >   File "/nix/store/g1wfp82pn8w93ijzirndj9a9k7wnirh0-python3.12-asgiref-3.8.1/lib/python3.12/site-packages/asgiref/testing.py", line 58, in __del__
┃        >     self.stop(exceptions=False)
┃        >   File "/nix/store/g1wfp82pn8w93ijzirndj9a9k7wnirh0-python3.12-asgiref-3.8.1/lib/python3.12/site-packages/asgiref/testing.py", line 49, in stop
┃        >     if not self.future.done():
┃        >            ^^^^^^^^^^^
┃        > AttributeError: 'ApplicationCommunicator' object has no attribute 'future'
┃        > sys:1: RuntimeWarning: coroutine 'OpenTelemetryMiddleware.__call__' was never awaited
┃        > RuntimeWarning: Enable tracemalloc to get the object allocation traceback
┃        > /nix/store/1r32fki5z5ivgaikgh8pq0r6vz3b0jpj-stdenv-linux/setup: line 1655: pop_var_context: head of shell_variables not a function context
┃        For full logs, run 'nix log /nix/store/big6ki0b4a3yzhjcq1d9j10hlsywfyb8-python3.12-opentelemetry-instrumentation-asgi-0.46b0.drv'.
```
