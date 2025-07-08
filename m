From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.password-strength: init at 0.0.3
Date: Tue, 08 Jul 2025 16:13:49 +0000
Message-ID: <423522.patch.5837c0002df0@nixpkgs.nixlore.dev>
In-Reply-To: <423522@nixpkgs.nixlore.dev>
References: <423522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423522/commits/5837c0002df0b53f1edc424d5894813803fbfd35
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 .../password-strength/default.nix             | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/password-strength/default.nix

diff --git a/pkgs/development/python-modules/password-strength/default.nix b/pkgs/development/python-modules/password-strength/default.nix
new file mode 100644
index 000000000000..edaa40cdbbf5
--- /dev/null
+++ b/pkgs/development/python-modules/password-strength/default.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  six,
+  nose2,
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
+  dependencies = [
+    six
+  ];
+
+  # tests use nose
+  doCheck = false;
+
+  pythonImportsCheck = [ "password_strength" ];
+
+  meta = {
+    description = "Password strength and validation checker";
+    homepage = "https://github.com/kolypto/py-password-strength";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ ethancedwards8 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8f5e38d309f4..2bbaa7d35aa3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11200,6 +11200,8 @@ self: super: with self; {
 
   password-entropy = callPackage ../development/python-modules/password-entropy { };
 
+  password-strength = callPackage ../development/python-modules/password-strength { };
+
   paste = callPackage ../development/python-modules/paste { };
 
   pastedeploy = callPackage ../development/python-modules/pastedeploy { };
