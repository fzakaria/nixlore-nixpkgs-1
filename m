From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/61] python313Packages.python-picnic-api2: init at 1.2.2
Date: Sun, 02 Mar 2025 20:04:01 +0000
Message-ID: <386461.patch.6e517f395224@nixpkgs.nixlore.dev>
In-Reply-To: <386461@nixpkgs.nixlore.dev>
References: <386461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386461/commits/6e517f395224a50c6875e8810d54bfa5f58be45b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-picnic-api2/default.nix            | 54 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/development/python-modules/python-picnic-api2/default.nix

diff --git a/pkgs/development/python-modules/python-picnic-api2/default.nix b/pkgs/development/python-modules/python-picnic-api2/default.nix
new file mode 100644
index 000000000000..aea6359f8abc
--- /dev/null
+++ b/pkgs/development/python-modules/python-picnic-api2/default.nix
@@ -0,0 +1,54 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  lib,
+  poetry-core,
+  pytestCheckHook,
+  python-dotenv,
+  requests,
+  typing-extensions,
+}:
+
+buildPythonPackage rec {
+  pname = "python-picnic-api2";
+  version = "1.2.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "codesalatdev";
+    repo = "python-picnic-api";
+    tag = "v${version}";
+    hash = "sha256-pO0aIdMKSC8AT/Bu5axl1NZbbF8IM/cOygLRT8eRKlU=";
+  };
+
+  build-system = [ poetry-core ];
+
+  dependencies = [
+    requests
+    typing-extensions
+  ];
+
+  pythonImportsCheck = [ "python_picnic_api2" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  disabledTestPaths = [
+    # tests access the actual API
+    "integration_tests"
+  ];
+
+  disabledTests = [
+    # tests don't expect requests to come with the br transfer-encoding
+    "test_update_auth_token"
+  ];
+
+  meta = {
+    changelog = "https://github.com/codesalatdev/python-picnic-api/releases/tag/${src.tag}";
+    description = "Fork of the Unofficial Python wrapper for the Picnic API";
+    homepage = "https://github.com/codesalatdev/python-picnic-api";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e69028c5f95d..751f97f0c513 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13616,6 +13616,8 @@ self: super: with self; {
 
   python-picnic-api = callPackage ../development/python-modules/python-picnic-api { };
 
+  python-picnic-api2 = callPackage ../development/python-modules/python-picnic-api2 { };
+
   python-pidfile = callPackage ../development/python-modules/python-pidfile { };
 
   python-pipedrive = callPackage ../development/python-modules/python-pipedrive { };
