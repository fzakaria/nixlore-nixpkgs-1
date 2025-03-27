From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python313Packages.unstructured-client: init at 0.31.5
Date: Thu, 27 Mar 2025 16:15:30 +0000
Message-ID: <393767.patch.f70c18307d83@nixpkgs.nixlore.dev>
In-Reply-To: <393767@nixpkgs.nixlore.dev>
References: <393767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393767/commits/f70c18307d83adfc9cf10f7ccc454ef029660bf4
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../unstructured-client/default.nix           | 75 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 77 insertions(+)
 create mode 100644 pkgs/development/python-modules/unstructured-client/default.nix

diff --git a/pkgs/development/python-modules/unstructured-client/default.nix b/pkgs/development/python-modules/unstructured-client/default.nix
new file mode 100644
index 000000000000..9de30ac6f1fb
--- /dev/null
+++ b/pkgs/development/python-modules/unstructured-client/default.nix
@@ -0,0 +1,75 @@
+{
+  aiofiles,
+  buildPythonPackage,
+  cryptography,
+  deepdiff,
+  eval-type-backport,
+  fetchFromGitHub,
+  httpx,
+  lib,
+  nest-asyncio,
+  poetry-core,
+  pydantic,
+  pypdf,
+  pytest-asyncio,
+  pytestCheckHook,
+  python,
+  python-dateutil,
+  requests-toolbelt,
+  typing-inspection,
+}:
+
+buildPythonPackage rec {
+  pname = "unstructured-client";
+  version = "0.31.5";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Unstructured-IO";
+    repo = "unstructured-python-client";
+    tag = "v${version}";
+    hash = "sha256-b5Hnp3XKuuGUWEFhQzTArUUWbsZ2+Q2Iz+3+WjMn4XU=";
+  };
+
+  preBuild = ''
+    ${python.interpreter} scripts/prepare_readme.py
+  '';
+
+  build-system = [ poetry-core ];
+
+  dependencies = [
+    aiofiles
+    cryptography
+    eval-type-backport
+    httpx
+    nest-asyncio
+    pydantic
+    pypdf
+    python-dateutil
+    requests-toolbelt
+    typing-inspection
+  ];
+
+  pythonImportsCheck = [ "unstructured_client" ];
+
+  nativeCheckInputs = [
+    deepdiff
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  pytestFlagsArray = [
+    # see test-unit in Makefile
+    "_test_unstructured_client"
+    "-k"
+    "unit"
+  ];
+
+  meta = {
+    changelog = "https://github.com/Unstructured-IO/unstructured-python-client/blob/${src.tag}/RELEASES.md";
+    description = "Python Client SDK for Unstructured API";
+    homepage = "https://github.com/Unstructured-IO/unstructured-python-client";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3b1982ae6fb8..0a9c9ca564f6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18554,6 +18554,8 @@ self: super: with self; {
 
   unstructured-api-tools = callPackage ../development/python-modules/unstructured-api-tools { };
 
+  unstructured-client = callPackage ../development/python-modules/unstructured-client { };
+
   unstructured-inference = callPackage ../development/python-modules/unstructured-inference { };
 
   untangle = callPackage ../development/python-modules/untangle { };
