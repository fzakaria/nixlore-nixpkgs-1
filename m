From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] python3Packages.pytestCheckXfailHook: init
Date: Sun, 29 Oct 2023 14:21:53 +0000
Message-ID: <264175.patch.1cf697174b40@nixpkgs.nixlore.dev>
In-Reply-To: <264175@nixpkgs.nixlore.dev>
References: <264175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264175/commits/1cf697174b40d1bf11d6f840cc52fececc4e506b
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/python/hooks/default.nix     |   9 ++
 .../python/hooks/pytest-check-xfail-hook.sh   |   7 +
 .../pytest-nixpkgs-xfail-hook/default.nix     |  26 ++++
 .../src/pyproject.toml                        |  10 ++
 .../src/pytest_nixpkgs_xfail_hook.py          | 135 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 6 files changed, 189 insertions(+)
 create mode 100644 pkgs/development/interpreters/python/hooks/pytest-check-xfail-hook.sh
 create mode 100644 pkgs/development/python-modules/pytest-nixpkgs-xfail-hook/default.nix
 create mode 100644 pkgs/development/python-modules/pytest-nixpkgs-xfail-hook/src/pyproject.toml
 create mode 100644 pkgs/development/python-modules/pytest-nixpkgs-xfail-hook/src/pytest_nixpkgs_xfail_hook.py

diff --git a/pkgs/development/interpreters/python/hooks/default.nix b/pkgs/development/interpreters/python/hooks/default.nix
index ba51c43822d4..2ca87d62e3a4 100644
--- a/pkgs/development/interpreters/python/hooks/default.nix
+++ b/pkgs/development/interpreters/python/hooks/default.nix
@@ -103,6 +103,15 @@ in {
       };
     } ./pytest-check-hook.sh) {};
 
+  pytestCheckXfailHook = callPackage ({ makePythonHook, pytestCheckHook, pytest-nixpkgs-xfail-hook }:
+    makePythonHook {
+      name = "pytest-check-xfail-hook";
+      propagatedBuildInputs = [
+        pytestCheckHook
+        pytest-nixpkgs-network-xfail
+      ];
+    } ./pytest-check-xfail-hook.sh) {};
+
   pythonCatchConflictsHook = callPackage ({ makePythonHook, setuptools }:
     makePythonHook {
       name = "python-catch-conflicts-hook";
diff --git a/pkgs/development/interpreters/python/hooks/pytest-check-xfail-hook.sh b/pkgs/development/interpreters/python/hooks/pytest-check-xfail-hook.sh
new file mode 100644
index 000000000000..0642ea5697dc
--- /dev/null
+++ b/pkgs/development/interpreters/python/hooks/pytest-check-xfail-hook.sh
@@ -0,0 +1,7 @@
+# Setup hook ensuring pytest_nixpkgs_network_xfail runs during pytestCheckPhase
+echo "Sourcing pytest-check-network-xfail-hook"
+
+if [ -z "${dontUsePytestCheck-}" ] && [ -z "${installCheckPhase-}" ]; then
+    echo "Using pytestCheckXfailHook"
+    pytestFlagsArray+=(-p nixpkgs_xfail_hook)
+fi
diff --git a/pkgs/development/python-modules/pytest-nixpkgs-xfail-hook/default.nix b/pkgs/development/python-modules/pytest-nixpkgs-xfail-hook/default.nix
new file mode 100644
index 000000000000..edcedc564815
--- /dev/null
+++ b/pkgs/development/python-modules/pytest-nixpkgs-xfail-hook/default.nix
@@ -0,0 +1,26 @@
+{ lib
+, buildPythonPackage
+, hatchling
+, pytest
+}:
+
+buildPythonPackage rec {
+  pname = "pytest-nixpkgs-xfail-hook";
+  version = "1.0.0";
+  pyproject = true;
+
+  src = ./src;
+
+  nativeBuildInputs = [ hatchling ];
+  buildInputs = [ pytest ];
+
+  doCheck = false; # no checks
+
+  pythonImportsCheck = [ "pytest_nixpkgs_xfail_hook" ];
+
+  meta = {
+    description = "Used in pytestCheckXfailHook";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.pbsds ];
+  };
+}
diff --git a/pkgs/development/python-modules/pytest-nixpkgs-xfail-hook/src/pyproject.toml b/pkgs/development/python-modules/pytest-nixpkgs-xfail-hook/src/pyproject.toml
new file mode 100644
index 000000000000..9b84959b323a
--- /dev/null
+++ b/pkgs/development/python-modules/pytest-nixpkgs-xfail-hook/src/pyproject.toml
@@ -0,0 +1,10 @@
+[build-system]
+requires = ["hatchling"]
+build-backend = "hatchling.build"
+
+[project]
+name = "pytest_nixpkgs_xfail_hook"
+version = "1.0.0"
+
+[project.entry-points.pytest11]
+nixpkgs_xfail_hook = "pytest_nixpkgs_xfail_hook"
diff --git a/pkgs/development/python-modules/pytest-nixpkgs-xfail-hook/src/pytest_nixpkgs_xfail_hook.py b/pkgs/development/python-modules/pytest-nixpkgs-xfail-hook/src/pytest_nixpkgs_xfail_hook.py
new file mode 100644
index 000000000000..84bc2a80ee30
--- /dev/null
+++ b/pkgs/development/python-modules/pytest-nixpkgs-xfail-hook/src/pytest_nixpkgs_xfail_hook.py
@@ -0,0 +1,135 @@
+import sys, os, pytest, importlib
+from _pytest.runner import pytest_runtest_makereport
+if sys.version_info >= (3, 4):
+    import importlib.util
+
+# format: importable.module:object.attr
+# inspired by https://packaging.python.org/en/latest/specifications/entry-points/
+
+DEFAULT_XFAIL_ENDPOINTS = [
+    # touches network
+    "aiohttp:ClientSession._request",
+    "asyncio.base_events:BaseEventLoop._create_connection_transport",
+    #"asyncio.base_events:BaseEventLoop.create_connection",
+    #"asyncio:open_connection",
+    "httpx:AsyncClient.get",
+    "httpx:AsyncClient.head",
+    "httpx:Request",
+    "requests:get",
+    "requests:head",
+    "requests:post",
+    "socket:create_connection",
+    "socket:socket.connect",
+    "urllib.request:Request",
+    "urllib.request:urlopen",
+    "urllib3.connection:HTTPConnection._new_conn",
+    "urllib3.connection:HTTPSConnection._new_conn",
+    "websockets:connect",
+]
+
+DEFAULT_XFAIL_EXCEPTIONS = [
+    # touched network
+    #""
+    #"httpx:ConnectError"
+]
+
+if "pytestXfailEndpoints" in os.environ:
+    DEFAULT_XFAIL_ENDPOINTS.clear()
+if "pytestXfailExceptions" in os.environ:
+    DEFAULT_XFAIL_EXCEPTIONS.clear()
+
+XFAIL_ENDPOINTS = DEFAULT_XFAIL_ENDPOINTS \
+    + os.environ.get("pytestXfailEndpoints", "").split() \
+    + os.environ.get("pytestExtraXfailEndpoints", "").split()
+XFAIL_EXCEPTIONS = DEFAULT_XFAIL_EXCEPTIONS \
+    + os.environ.get("pytestXfailExceptions", "").split() \
+    + os.environ.get("pytestExtraXfailExceptions", "").split()
+
+NotAvailable = object()
+
+
+def import_object(module: str, *attrpath: str, is_default: bool):
+    try:
+        if sys.version_info >= (3, 4):
+            if importlib.util.find_spec(module) is None:
+                raise ModuleNotFoundError(module)
+        item = importlib.import_module(module)
+    except (ModuleNotFoundError, ImportError):
+        if is_default:
+            return NotAvailable
+        else:
+            raise
+
+    for i, part in enumerate(attrpath):
+        assert hasattr(item, part), f"{module}:{'.'.join(attrpath[:i])} has no member {part!r}"
+        item = getattr(item, part)
+    return item
+
+
+# fail early, before pytest captures errors
+for endpoint in XFAIL_ENDPOINTS:
+    module, sep, attr = endpoint.partition(":")
+    assert module, f"Not a valid endpoint: {endpoint!r} (Missing module)"
+    assert sep,    f"Not a valid endpoint: {endpoint!r} (Missing : delimiter)"
+    assert attr,   f"Not a valid endpoint: {endpoint!r} (Missing attribute)"
+    import_object(module, *attr.split("."), is_default=endpoint in DEFAULT_XFAIL_ENDPOINTS)
+
+
+@pytest.fixture(scope="session", autouse=True)
+def stub_xfail_endpoints():
+    def mk_xfail_endpoint(endpoint: str):
+        def raise_xfail(*a, **kw):
+            # RFC: should we log *a and **kw?
+            pytest.xfail(f"{endpoint=} is expected to fail in nixpkgs sandbox")
+        return raise_xfail
+
+    for endpoint in XFAIL_ENDPOINTS:
+        module, sep, attr = endpoint.partition(":")
+        *attrpath, attr = attr.split(".")
+        item = import_object(module, *attrpath, is_default=endpoint in DEFAULT_XFAIL_ENDPOINTS)
+        if item is NotAvailable:
+            continue
+
+        assert hasattr(item, attr), f"{module}:{'.'.join(attrpath)} has no member {attr!r}"
+        setattr(item, attr, mk_xfail_endpoint(endpoint))
+
+    yield
+
+
+# dereference the exceptions ahead of time
+XFAIL_EXCEPTION_REFERENCES = {}
+for endpoint in XFAIL_EXCEPTIONS:
+    module, sep, attr = endpoint.partition(":")
+    assert module, f"Not a valid endpoint: {endpoint!r} (Missing module)"
+    assert sep,    f"Not a valid endpoint: {endpoint!r} (Missing : delimiter)"
+    assert attr,   f"Not a valid endpoint: {endpoint!r} (Missing attribute)"
+    exc_cls = import_object(module, *attr.split("."), is_default=endpoint in DEFAULT_XFAIL_EXCEPTIONS)
+    if exc_cls is NotAvailable:
+        continue
+
+    assert issubclass(exc_cls, BaseException), f"{endpoint} is not an exception: {exc_cls!r}"
+    XFAIL_EXCEPTION_REFERENCES[endpoint] = exc_cls
+
+
+def pytest_runtest_makereport(item, call, *, _orig=pytest_runtest_makereport):
+    """
+    Modifies test results after-the-fact. The function name is magic.
+    https://docs.pytest.org/en/7.1.x/reference/reference.html?highlight=pytest_runtest_makereport#std-hook-pytest_runtest_makereport
+    """
+
+    def iterate_exc_chain(exc: Exception):
+        "Yields all exceptions in exception chain"
+        yield exc
+        if getattr(exc, "__context__", None) is not None:
+            yield from iterate_exc_chain(exc.__context__)
+        if getattr(exc, "__cause__", None) is not None:
+            yield from iterate_exc_chain(exc.__cause__)
+
+    tr = _orig(item, call)
+    if call.excinfo is not None:
+        for exc in iterate_exc_chain(call.excinfo.value):
+            for endpoint, xfailed_exc_cls in XFAIL_EXCEPTION_REFERENCES.items():
+                if isinstance(exc, xfailed_exc_cls):
+                    tr.outcome = "skipped"
+                    tr.wasxfail = f"reason: {endpoint=} is an expected failure in nixpkgs sandbox"
+    return tr
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 73bd3bb17c1f..01e4a1318e60 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11191,6 +11191,8 @@ self: super: with self; {
 
   pytest-mypy-plugins = callPackage ../development/python-modules/pytest-mypy-plugins { };
 
+  pytest-nixpkgs-network-xfail = callPackage ../development/python-modules/pytest-nixpkgs-network-xfail { };
+
   pytest-openfiles = callPackage ../development/python-modules/pytest-openfiles { };
 
   pytest-order = callPackage ../development/python-modules/pytest-order { };
