From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] python312Packages.password-strength: init at 0.0.3
Date: Thu, 21 Nov 2024 16:58:08 +0000
Message-ID: <357939.patch.b4775bda7ca8@nixpkgs.nixlore.dev>
In-Reply-To: <357939@nixpkgs.nixlore.dev>
References: <357939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357939/commits/b4775bda7ca8227e5ea5ba87591e1598bb3d0e24
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../password-strength/default.nix             | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/password-strength/default.nix

diff --git a/pkgs/development/python-modules/password-strength/default.nix b/pkgs/development/python-modules/password-strength/default.nix
new file mode 100644
index 000000000000..33b109538df2
--- /dev/null
+++ b/pkgs/development/python-modules/password-strength/default.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  six,
+  unittestCheckHook,
+}:
+let
+  version = "0.0.3";
+
+  src = fetchFromGitHub {
+    owner = "kolypto";
+    repo = "py-password-strength";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-8zjyo0jC4PxFJxM0VZ/u29heqqO5UbkOKAVxtNkcb7U=";
+  };
+in
+buildPythonPackage {
+  pname = "password-strength";
+  inherit version src;
+  pyproject = true;
+
+  build-system = [ setuptools ];
+
+  dependencies = [ six ];
+
+  pythonImportsCheck = [ "password_strength" ];
+
+  # nativeCheckInputs = [ unittestCheckHook ];
+  #
+  # unittestFlagsArray = [
+  #   "-s"
+  #   "tests"
+  # ];
+
+  meta = {
+    description = "Password strength and validation.";
+    homepage = "https://github.com/kolypto/py-password-strength";
+    changelog = "https://github.com/kolypto/py-password-strength/blob/${src.rev}/CHANGES.txt";
+    license = with lib.licenses; [ mit ];
+    maintainers = with lib.maintainers; [ pluiedev ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c03987456046..87ac1f528a7f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9888,6 +9888,8 @@ self: super: with self; {
 
   passlib = callPackage ../development/python-modules/passlib { };
 
+  password-strength = callPackage ../development/python-modules/password-strength { };
+
   paste = callPackage ../development/python-modules/paste { };
 
   pastedeploy = callPackage ../development/python-modules/pastedeploy { };
