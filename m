From: "sid115" <sid115@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python312Packages.slowapi
Date: Tue, 18 Feb 2025 13:05:20 +0000
Message-ID: <383100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383100
X-GitHub-Login: sid115
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce
```shell
cd nixpkgs
nix-build -A python312Packages.slowapi
```
### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/288088102

### Relevant log output
```console
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing pypa-build-hook
Using pypaBuildPhase
Sourcing python-runtime-deps-check-hook
Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing pytest-check-hook
Using pytestCheckPhase
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/lgpqm0sqchrn2ihp9iyrhasqpgrn3ij0-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/tests/test_starlette_extension.py"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
The "poetry.dev-dependencies" section is deprecated and will be removed in a future version. Use "poetry.group.dev.dependencies" instead.
Successfully built slowapi-0.1.9-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for slowapi-0.1.9-py3-none-any.whl
Finished executing pythonRuntimeDepsCheck
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Executing pypaInstallPhase
Successfully installed slowapi-0.1.9-py3-none-any.whl
Finished executing pypaInstallPhase
Running phase: pythonOutputDistPhase
@nix { "action": "setPhase", "phase": "pythonOutputDistPhase" }
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
shrinking RPATHs of ELF executables and libraries in /nix/store/x9jxg3lfggmzip6yvhqpla5gla81sqsr-python3.12-slowapi-0.1.9
checking for references to /build/ in /nix/store/x9jxg3lfggmzip6yvhqpla5gla81sqsr-python3.12-slowapi-0.1.9...
patching script interpreter paths in /nix/store/x9jxg3lfggmzip6yvhqpla5gla81sqsr-python3.12-slowapi-0.1.9
stripping (with command strip and flags -S -p) in  /nix/store/x9jxg3lfggmzip6yvhqpla5gla81sqsr-python3.12-slowapi-0.1.9/lib
shrinking RPATHs of ELF executables and libraries in /nix/store/619c5gqrh8akwi6q5j2n4kh5vybbpcl2-python3.12-slowapi-0.1.9-dist
checking for references to /build/ in /nix/store/619c5gqrh8akwi6q5j2n4kh5vybbpcl2-python3.12-slowapi-0.1.9-dist...
patching script interpreter paths in /nix/store/619c5gqrh8akwi6q5j2n4kh5vybbpcl2-python3.12-slowapi-0.1.9-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { "action": "setPhase", "phase": "installCheckPhase" }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { "action": "setPhase", "phase": "pythonCatchConflictsPhase" }
Running phase: pythonRemoveBinBytecodePhase
@nix { "action": "setPhase", "phase": "pythonRemoveBinBytecodePhase" }
Running phase: pythonImportsCheckPhase
@nix { "action": "setPhase", "phase": "pythonImportsCheckPhase" }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: slowapi
Running phase: pytestCheckPhase
@nix { "action": "setPhase", "phase": "pytestCheckPhase" }
Executing pytestCheckPhase
pytest flags: -m pytest -k not\ test_endpoint_request_param_invalid\ and\ not\ test_endpoint_response_param_invalid\ and\ not\ test_multiple_decorators
============================= test session starts ==============================
platform linux -- Python 3.12.8, pytest-8.3.4, pluggy-1.5.0
rootdir: /build/source
configfile: pyproject.toml
plugins: anyio-4.8.0
collecting ... ^Mcollected 100 items / 27 deselected / 73 selected                              

tests/test_base.py .                                                     [  1%]
tests/test_fastapi_extension.py ....................................     [ 50%]
tests/test_starlette_extension.py .........FFFFFF.....................   [100%]

=================================== FAILURES ===================================
_________ TestDecorators.test_headers_no_breach[build_starlette_app0] __________

self = <tests.test_starlette_extension.TestDecorators object at 0x7ffff4b5ae40>
build_starlette_app = <function TestSlowapi.build_starlette_app.<locals>._factory at 0x7ffff43a8b80>

    def test_headers_no_breach(self, build_starlette_app):
        app, limiter = build_starlette_app(
            headers_enabled=True, key_func=get_remote_address
        )
    
        @app.route("/t1")
        @limiter.limit("10/minute")
        def t1(request: Request):
            return PlainTextResponse("test")
    
        @app.route("/t2")
        @limiter.limit("2/second; 5 per minute; 10/hour")
        def t2(request: Request):
            return PlainTextResponse("test")
    
        with hiro.Timeline().freeze():
            with TestClient(app) as cli:
                resp = cli.get("/t1")
                assert resp.headers.get("X-RateLimit-Limit") == "10"
                assert resp.headers.get("X-RateLimit-Remaining") == "9"
>               assert resp.headers.get("X-RateLimit-Reset") == str(
                    int(time.time() + 61)
                )
E               AssertionError: assert '1739880932.6435184' == '1739880932'
E                 
E                 - 1739880932
E                 + 1739880932.6435184

tests/test_starlette_extension.py:138: AssertionError
_________ TestDecorators.test_headers_no_breach[build_starlette_app1] __________

self = <tests.test_starlette_extension.TestDecorators object at 0x7ffff4b5b080>
build_starlette_app = <function TestSlowapi.build_starlette_app.<locals>._factory at 0x7ffff4306a20>

    def test_headers_no_breach(self, build_starlette_app):
        app, limiter = build_starlette_app(
            headers_enabled=True, key_func=get_remote_address
        )
    
        @app.route("/t1")
        @limiter.limit("10/minute")
        def t1(request: Request):
            return PlainTextResponse("test")
    
        @app.route("/t2")
        @limiter.limit("2/second; 5 per minute; 10/hour")
        def t2(request: Request):
            return PlainTextResponse("test")
    
        with hiro.Timeline().freeze():
            with TestClient(app) as cli:
                resp = cli.get("/t1")
                assert resp.headers.get("X-RateLimit-Limit") == "10"
                assert resp.headers.get("X-RateLimit-Remaining") == "9"
>               assert resp.headers.get("X-RateLimit-Reset") == str(
                    int(time.time() + 61)
                )
E               AssertionError: assert '1739880932.6850564' == '1739880932'
E                 
E                 - 1739880932
E                 + 1739880932.6850564

tests/test_starlette_extension.py:138: AssertionError
_________ TestDecorators.test_headers_no_breach[build_starlette_app2] __________

self = <tests.test_starlette_extension.TestDecorators object at 0x7ffff4b5b230>
build_starlette_app = <function TestSlowapi.build_starlette_app.<locals>._factory at 0x7ffff4307a60>

    def test_headers_no_breach(self, build_starlette_app):
        app, limiter = build_starlette_app(
            headers_enabled=True, key_func=get_remote_address
        )
    
        @app.route("/t1")
        @limiter.limit("10/minute")
        def t1(request: Request):
            return PlainTextResponse("test")
    
        @app.route("/t2")
        @limiter.limit("2/second; 5 per minute; 10/hour")
        def t2(request: Request):
            return PlainTextResponse("test")
    
        with hiro.Timeline().freeze():
            with TestClient(app) as cli:
                resp = cli.get("/t1")
                assert resp.headers.get("X-RateLimit-Limit") == "10"
                assert resp.headers.get("X-RateLimit-Remaining") == "9"
>               assert resp.headers.get("X-RateLimit-Reset") == str(
                    int(time.time() + 61)
                )
E               AssertionError: assert '1739880932.706353' == '1739880932'
E                 
E                 - 1739880932
E                 + 1739880932.706353

tests/test_starlette_extension.py:138: AssertionError
___________ TestDecorators.test_headers_breach[build_starlette_app0] ___________

self = <tests.test_starlette_extension.TestDecorators object at 0x7ffff4b5b3e0>
build_starlette_app = <function TestSlowapi.build_starlette_app.<locals>._factory at 0x7ffff43a8f40>

    def test_headers_breach(self, build_starlette_app):
        app, limiter = build_starlette_app(
            headers_enabled=True, key_func=get_remote_address
        )
    
        @app.route("/t1")
        @limiter.limit("2/second; 10 per minute; 20/hour")
        def t(request: Request):
            return PlainTextResponse("test")
    
        with hiro.Timeline().freeze() as timeline:
            with TestClient(app) as cli:
                for i in range(11):
                    resp = cli.get("/t1")
                    timeline.forward(1)
    
                assert resp.headers.get("X-RateLimit-Limit") == "10"
                assert resp.headers.get("X-RateLimit-Remaining") == "0"
>               assert resp.headers.get("X-RateLimit-Reset") == str(
                    int(time.time() + 50)
                )
E               AssertionError: assert '1739880932.726488' == '1739880932'
E                 
E                 - 1739880932
E                 + 1739880932.726488

tests/test_starlette_extension.py:169: AssertionError
------------------------------ Captured log call -------------------------------
WARNING  slowapi:extension.py:510 ratelimit 10 per 1 minute (testclient) exceeded at endpoint: /t1
___________ TestDecorators.test_headers_breach[build_starlette_app1] ___________

self = <tests.test_starlette_extension.TestDecorators object at 0x7ffff4b5b4d0>
build_starlette_app = <function TestSlowapi.build_starlette_app.<locals>._factory at 0x7ffff43a99e0>

    def test_headers_breach(self, build_starlette_app):
        app, limiter = build_starlette_app(
            headers_enabled=True, key_func=get_remote_address
        )
    
        @app.route("/t1")
        @limiter.limit("2/second; 10 per minute; 20/hour")
        def t(request: Request):
            return PlainTextResponse("test")
    
        with hiro.Timeline().freeze() as timeline:
            with TestClient(app) as cli:
                for i in range(11):
                    resp = cli.get("/t1")
                    timeline.forward(1)
    
                assert resp.headers.get("X-RateLimit-Limit") == "10"
                assert resp.headers.get("X-RateLimit-Remaining") == "0"
>               assert resp.headers.get("X-RateLimit-Reset") == str(
                    int(time.time() + 50)
                )
E               AssertionError: assert '1739880932.7564113' == '1739880932'
E                 
E                 - 1739880932
E                 + 1739880932.7564113

tests/test_starlette_extension.py:169: AssertionError
------------------------------ Captured log call -------------------------------
WARNING  slowapi:extension.py:510 ratelimit 10 per 1 minute (testclient) exceeded at endpoint: /t1
___________ TestDecorators.test_headers_breach[build_starlette_app2] ___________

self = <tests.test_starlette_extension.TestDecorators object at 0x7ffff4b5b620>
build_starlette_app = <function TestSlowapi.build_starlette_app.<locals>._factory at 0x7ffff4a54040>

    def test_headers_breach(self, build_starlette_app):
        app, limiter = build_starlette_app(
            headers_enabled=True, key_func=get_remote_address
        )
    
        @app.route("/t1")
        @limiter.limit("2/second; 10 per minute; 20/hour")
        def t(request: Request):
            return PlainTextResponse("test")
    
        with hiro.Timeline().freeze() as timeline:
            with TestClient(app) as cli:
                for i in range(11):
                    resp = cli.get("/t1")
                    timeline.forward(1)
    
                assert resp.headers.get("X-RateLimit-Limit") == "10"
                assert resp.headers.get("X-RateLimit-Remaining") == "0"
>               assert resp.headers.get("X-RateLimit-Reset") == str(
                    int(time.time() + 50)
                )
E               AssertionError: assert '1739880932.784331' == '1739880932'
E                 
E                 - 1739880932
E                 + 1739880932.784331

tests/test_starlette_extension.py:169: AssertionError
------------------------------ Captured log call -------------------------------
WARNING  slowapi:extension.py:510 ratelimit 10 per 1 minute (testclient) exceeded at endpoint: /t1
=============================== warnings summary ===============================
tests/test_starlette_extension.py: 21 warnings
  /nix/store/28jcd5q8nkck4lmnimnjl926vvm9lbck-python3.12-starlette-0.45.2/lib/python3.12/site-packages/starlette/applications.py:192: DeprecationWarning: The `route` decorator is deprecated, and will be removed >
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_starlette_extension.py::TestDecorators::test_headers_no_breach[build_starlette_app0] - AssertionError: assert '1739880932.6435184' == '1739880932'
FAILED tests/test_starlette_extension.py::TestDecorators::test_headers_no_breach[build_starlette_app1] - AssertionError: assert '1739880932.6850564' == '1739880932'
FAILED tests/test_starlette_extension.py::TestDecorators::test_headers_no_breach[build_starlette_app2] - AssertionError: assert '1739880932.706353' == '1739880932'
FAILED tests/test_starlette_extension.py::TestDecorators::test_headers_breach[build_starlette_app0] - AssertionError: assert '1739880932.726488' == '1739880932'
FAILED tests/test_starlette_extension.py::TestDecorators::test_headers_breach[build_starlette_app1] - AssertionError: assert '1739880932.7564113' == '1739880932'
FAILED tests/test_starlette_extension.py::TestDecorators::test_headers_breach[build_starlette_app2] - AssertionError: assert '1739880932.784331' == '1739880932'
=========== 6 failed, 67 passed, 27 deselected, 21 warnings in 2.13s ===========
```
### Additional context

The build also fails for `python313Packages.slowapi` on x64. I cannot test on other platforms.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.76, NixOS, 24.11 (Vicuna), 24.11.20250213.0b73e36`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/h3g3hcnwm00lhr41fj9d9ahy002d6h7k-source`

### Notify maintainers

@fabaff
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/383100
