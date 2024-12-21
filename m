From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.opentelemetry-instrumentation-grpc: fix build
Date: Sat, 21 Dec 2024 13:42:58 +0000
Message-ID: <362781.c2558126248@nixpkgs.nixlore.dev>
In-Reply-To: <362781@nixpkgs.nixlore.dev>
References: <362781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362781#issuecomment-2558126248
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @thiagokokada Could you please tell me why darwin fails?

```
error: builder for '/nix/store/j7sscsc590x4r1hd4frfcz22s09xda84-python3.11-opentelemetry-instrumentation-grpc-0.48b0.drv' failed with exit code 1;
       last 25 log lines:
       >     self.assertEqual(span.instrumentation_info.name, module.__name__)
       >
       > instrumentation/opentelemetry-instrumentation-grpc/tests/test_aio_client_interceptor.py: 4 warnings
       > instrumentation/opentelemetry-instrumentation-grpc/tests/test_aio_server_interceptor.py: 7 warnings
       > instrumentation/opentelemetry-instrumentation-grpc/tests/test_client_interceptor.py: 5 warnings
       > instrumentation/opentelemetry-instrumentation-grpc/tests/test_client_interceptor_filter.py: 9 warnings
       > instrumentation/opentelemetry-instrumentation-grpc/tests/test_server_interceptor.py: 7 warnings
       > instrumentation/opentelemetry-instrumentation-grpc/tests/test_server_interceptor_filter.py: 2 warnings
       >   /nix/store/ys08sqfnk9srskb6naf89vvhlhwyf71p-python3.11-opentelemetry-test-utils-0.48b0/lib/python3.11/site-packages/opentelemetry/test/test_base.py:75: DeprecationWarning: Call to deprecated function (or staticmethod) instrumentation_info. (You should use instrumentation_scope) -- Deprecated since version 1.11.1.
       >     self.assertEqual(span.instrumentation_info.version, module.__version__)
       >
       > ../../../../../../nix/store/rksdmbizhqz3vb09jwji1zcxhcfs4k3m-python3.11-pytest-8.3.3/lib/python3.11/site-packages/_pytest/cacheprovider.py:475
       >   /nix/store/rksdmbizhqz3vb09jwji1zcxhcfs4k3m-python3.11-pytest-8.3.3/lib/python3.11/site-packages/_pytest/cacheprovider.py:475: PytestCacheWarning: could not create cache path /private/tmp/nix-build-python3.11-opentelemetry-instrumentation-grpc-0.48b0.drv-0/source/.pytest_cache/v/cache/nodeids: [Errno 13] Permission denied: '/private/tmp/nix-build-python3.11-opentelemetry-instrumentation-grpc-0.48b0.drv-0/source/pytest-cache-files-w7dzuyrg'
       >     config.cache.set("cache/nodeids", sorted(self.cached_nodeids))
       >
       > ../../../../../../nix/store/rksdmbizhqz3vb09jwji1zcxhcfs4k3m-python3.11-pytest-8.3.3/lib/python3.11/site-packages/_pytest/cacheprovider.py:429
       >   /nix/store/rksdmbizhqz3vb09jwji1zcxhcfs4k3m-python3.11-pytest-8.3.3/lib/python3.11/site-packages/_pytest/cacheprovider.py:429: PytestCacheWarning: could not create cache path /private/tmp/nix-build-python3.11-opentelemetry-instrumentation-grpc-0.48b0.drv-0/source/.pytest_cache/v/cache/lastfailed: [Errno 13] Permission denied: '/private/tmp/nix-build-python3.11-opentelemetry-instrumentation-grpc-0.48b0.drv-0/source/pytest-cache-files-lr99t_oa'
       >     config.cache.set("cache/lastfailed", self.lastfailed)
       >
       > ../../../../../../nix/store/rksdmbizhqz3vb09jwji1zcxhcfs4k3m-python3.11-pytest-8.3.3/lib/python3.11/site-packages/_pytest/stepwise.py:51
       >   /nix/store/rksdmbizhqz3vb09jwji1zcxhcfs4k3m-python3.11-pytest-8.3.3/lib/python3.11/site-packages/_pytest/stepwise.py:51: PytestCacheWarning: could not create cache path /private/tmp/nix-build-python3.11-opentelemetry-instrumentation-grpc-0.48b0.drv-0/source/.pytest_cache/v/cache/stepwise: [Errno 13] Permission denied: '/private/tmp/nix-build-python3.11-opentelemetry-instrumentation-grpc-0.48b0.drv-0/source/pytest-cache-files-b2fldmh1'
       >     session.config.cache.set(STEPWISE_CACHE_DIR, [])
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > ========== 2 failed, 132 passed, 10 deselected, 97 warnings in 9.55s ===========
       For full logs, run 'nix log /nix/store/j7sscsc590x4r1hd4frfcz22s09xda84-python3.11-opentelemetry-instrumentation-grpc-0.48b0.drv'.
```

Adding `preBuild = "TMPDIR=$(mkdir -p)";` should do the tricky.
