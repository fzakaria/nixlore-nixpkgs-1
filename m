From: "marcomayer" <marcomayer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python311Packages.hypothesis` build failure on x86_64-linux as of `a971794a`
Date: Mon, 12 Feb 2024 07:43:01 +0000
Message-ID: <287911.c1938179221@nixpkgs.nixlore.dev>
In-Reply-To: <287911@nixpkgs.nixlore.dev>
References: <287911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287911#issuecomment-1938179221
X-GitHub-Login: marcomayer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got the same error trying to build python311.openai after update nix pkgs:

```
error: builder for '/nix/store/fl2nqrg8mxwgqchf5952z62bldjjq3nm-python3.11-openai-1.11.1.drv' failed with exit code 1;
       last 25 log lines:
       > /build/source/tests/test_client.py:901
       > /build/source/tests/test_client.py:889
       > /nix/store/s4rv3aczan010wa1aiq0pabn728vnhjx-python3.11-openai-1.11.1/lib/python3.11/site-packages/openai/_base_client.py:481
       > /nix/store/s4rv3aczan010wa1aiq0pabn728vnhjx-python3.11-openai-1.11.1/lib/python3.11/site-packages/openai/_base_client.py:427
       > /nix/store/qsynadqqmbf6mid9jh88syays2hpnxl9-python3.11-httpx-0.26.0/lib/python3.11/site-packages/httpx/_urls.py:115
       > /nix/store/qsynadqqmbf6mid9jh88syays2hpnxl9-python3.11-httpx-0.26.0/lib/python3.11/site-packages/httpx/_urlparse.py:261
       > /nix/store/qsynadqqmbf6mid9jh88syays2hpnxl9-python3.11-httpx-0.26.0/lib/python3.11/site-packages/httpx/_urlparse.py:462
       > /nix/store/xg7f3xg4l3w4apmialnid8lm61jdrf57-python3-3.11.7/lib/python3.11/re/__init__.py:223
       > ------------------------------ Captured log call -------------------------------
       > DEBUG    openai._base_client:_base_client.py:439 Request options: {'method': 'get', 'url': '/foo'}
       > DEBUG    openai._base_client:_base_client.py:439 Request options: {'method': 'get', 'url': '/foo'}
       > DEBUG    openai._base_client:_base_client.py:439 Request options: {'method': 'get', 'url': '/foo'}
       > DEBUG    openai._base_client:_base_client.py:439 Request options: {'method': 'get', 'url': '/foo'}
       > DEBUG    openai._base_client:_base_client.py:439 Request options: {'method': 'get', 'url': '/foo'}
       > DEBUG    openai._base_client:_base_client.py:439 Request options: {'method': 'get', 'url': '/foo'}
       > DEBUG    openai._base_client:_base_client.py:439 Request options: {'method': 'get', 'url': '/foo'}
       > DEBUG    openai._base_client:_base_client.py:439 Request options: {'method': 'get', 'url': '/foo'}
       > DEBUG    openai._base_client:_base_client.py:439 Request options: {'method': 'get', 'url': '/foo'}
       > DEBUG    openai._base_client:_base_client.py:439 Request options: {'method': 'get', 'url': '/foo'}
       > DEBUG    openai._base_client:_base_client.py:439 Request options: {'method': 'get', 'url': '/foo'}
       > =========================== short test summary info ============================
       > FAILED tests/test_client.py::TestOpenAI::test_copy_build_request - AssertionError
       > FAILED tests/test_client.py::TestAsyncOpenAI::test_copy_build_request - AssertionError
       > ======================== 2 failed, 235 passed in 7.46s =========================
       > /nix/store/jrcd51baalazjfg8s5qjlpkpl9nmqiqx-stdenv-linux/setup: line 1582: pop_var_context: head of shell_variables not a function context
```
