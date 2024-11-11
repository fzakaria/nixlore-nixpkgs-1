From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python312Packages.baize: init at 0.22.2
Date: Mon, 11 Nov 2024 23:34:23 +0000
Message-ID: <355304.patch.9b5e8ffade72@nixpkgs.nixlore.dev>
In-Reply-To: <355304@nixpkgs.nixlore.dev>
References: <355304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355304/commits/9b5e8ffade72001d127ab4ffc25ad83867f1711e
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/baize/default.nix          | 53 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/python-modules/baize/default.nix

diff --git a/pkgs/development/python-modules/baize/default.nix b/pkgs/development/python-modules/baize/default.nix
new file mode 100644
index 000000000000..fc0534df0df4
--- /dev/null
+++ b/pkgs/development/python-modules/baize/default.nix
@@ -0,0 +1,53 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  httpx,
+  lib,
+  pdm-pep517,
+  pytest-asyncio,
+  pytestCheckHook,
+  setuptools,
+  starlette,
+  typing-extensions,
+}:
+
+buildPythonPackage rec {
+  pname = "baize";
+  version = "0.22.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "abersheeran";
+    repo = "baize";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-vsYt1q8QEDmEXjd8dlzHr85Fz3YAjPowS+oBWYGbG1o=";
+  };
+
+  build-system = [
+    pdm-pep517
+    setuptools
+  ];
+
+  pythonImportsCheck = [ "baize" ];
+
+  nativeCheckInputs = [
+    httpx
+    pytest-asyncio
+    pytestCheckHook
+    starlette
+  ];
+
+  disabledTests = [
+    # test relies on last modified date, which is set to 1970-01-01 in the sandbox
+    "test_files"
+    # starlette.testclient.WebSocketDenialResponse
+    "test_request_response"
+  ];
+
+  meta = {
+    description = "Powerful and exquisite WSGI/ASGI framework/toolkit";
+    homepage = "https://github.com/abersheeran/baize";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cb43236da5fb..be1519bf446f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1398,6 +1398,8 @@ self: super: with self; {
     enablePython = true;
   });
 
+  baize = callPackage ../development/python-modules/baize { };
+
   bambi = callPackage ../development/python-modules/bambi { };
 
   pad4pi = callPackage ../development/python-modules/pad4pi { };
