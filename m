From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.password-strength: init at 0.0.3
Date: Tue, 08 Jul 2025 13:20:29 +0000
Message-ID: <423477.patch.6bbd07780850@nixpkgs.nixlore.dev>
In-Reply-To: <423477@nixpkgs.nixlore.dev>
References: <423477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423477/commits/6bbd07780850ef8ea9ec02910be90fc5b21fd1d8
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 .../password-strength/default.nix             | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/password-strength/default.nix

diff --git a/pkgs/development/python-modules/password-strength/default.nix b/pkgs/development/python-modules/password-strength/default.nix
new file mode 100644
index 000000000000..6a82f0911ee1
--- /dev/null
+++ b/pkgs/development/python-modules/password-strength/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  six,
+}:
+
+buildPythonPackage rec {
+  pname = "password-strength";
+  version = "0.0.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "kolypto";
+    repo = "py-password-strength";
+    tag = "v${version}";
+    hash = "sha256-8zjyo0jC4PxFJxM0VZ/u29heqqO5UbkOKAVxtNkcb7U=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ six ];
+
+  # tests use nose
+  doCheck = false;
+
+  pythonImportsCheck = [ "password_strength" ];
+
+  meta = {
+    description = "Password strength and validation checker";
+    homepage = "https://github.com/kolypto/py-password-strength";
+    changelog = "https://github.com/kolypto/py-password-strength/releases/tag/v${version}";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ ethancedwards8 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index da5ba1c36992..48db91fd02f0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11201,6 +11201,8 @@ self: super: with self; {
 
   password-entropy = callPackage ../development/python-modules/password-entropy { };
 
+  password-strength = callPackage ../development/python-modules/password-strength { };
+
   paste = callPackage ../development/python-modules/paste { };
 
   pastedeploy = callPackage ../development/python-modules/pastedeploy { };
