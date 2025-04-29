From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python312Packages.test2ref: init at 0.8.2
Date: Tue, 29 Apr 2025 07:55:04 +0000
Message-ID: <402760.patch.a834a94ea79e@nixpkgs.nixlore.dev>
In-Reply-To: <402760@nixpkgs.nixlore.dev>
References: <402760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402760/commits/a834a94ea79e7109051e100ec024286677fbad66
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/test2ref/default.nix       | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/test2ref/default.nix

diff --git a/pkgs/development/python-modules/test2ref/default.nix b/pkgs/development/python-modules/test2ref/default.nix
new file mode 100644
index 000000000000..4b85ef83314b
--- /dev/null
+++ b/pkgs/development/python-modules/test2ref/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pdm-backend,
+  binaryornot,
+  pytest-cov-stub,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "test2ref";
+  version = "0.8.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "nbiotcloud";
+    repo = "test2ref";
+    tag = "v${version}";
+    hash = "sha256-Rgm7qZc1pFY/9gwzHjnI305Ch9enXzzWRsPZ7CQjzpQ=";
+  };
+
+  build-system = [
+    pdm-backend
+  ];
+
+  dependencies = [
+    binaryornot
+  ];
+
+  pythonImportsCheck = [ "test2ref" ];
+
+  nativeCheckInputs = [
+    pytest-cov-stub
+    pytestCheckHook
+  ];
+
+  meta = {
+    description = "Testing Against Learned Reference Data";
+    homepage = "https://github.com/nbiotcloud/test2ref";
+    changelog = "https://github.com/nbiotcloud/test2ref/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1f055b73bc97..cdff365e8b1f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17164,6 +17164,8 @@ self: super: with self; {
 
   test-tube = callPackage ../development/python-modules/test-tube { };
 
+  test2ref = callPackage ../development/python-modules/test2ref { };
+
   testbook = callPackage ../development/python-modules/testbook { };
 
   testcontainers = callPackage ../development/python-modules/testcontainers { };
