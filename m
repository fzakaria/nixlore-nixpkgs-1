From: "Tommimon" <37435103+Tommimon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python3Packages.modularcalculator: init at 1.4.3
Date: Sun, 01 Jun 2025 09:01:37 +0000
Message-ID: <412879.patch.b48d2eda0bf0@nixpkgs.nixlore.dev>
In-Reply-To: <412879@nixpkgs.nixlore.dev>
References: <412879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412879/commits/b48d2eda0bf02dfb6d938270535d90c20d76e91d
X-GitHub-Login: Tommimon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modularcalculator/default.nix             | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/modularcalculator/default.nix

diff --git a/pkgs/development/python-modules/modularcalculator/default.nix b/pkgs/development/python-modules/modularcalculator/default.nix
new file mode 100644
index 000000000000..0a4708f5f775
--- /dev/null
+++ b/pkgs/development/python-modules/modularcalculator/default.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  fetchpatch,
+  setuptools,
+  strct,
+  pytestCheckHook,
+  pyyaml,
+  scipy,
+}:
+
+buildPythonPackage rec {
+  pname = "modularcalculator";
+  version = "1.4.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "JordanL2";
+    repo = "ModularCalculator";
+    tag = version;
+    hash = "sha256-ZgGuw/+/GtsKxGHjinDxNs/bZZG/Du3GA9/oe+YqKyQ=";
+  };
+
+  nativeBuildInputs = [
+    setuptools
+  ];
+
+  propagatedBuildInputs = [
+    pyyaml
+    scipy
+  ];
+
+  dependencies = [ strct ];
+
+  meta = {
+    description = "Powerful modular calculator engine";
+    homepage = "https://github.com/JordanL2/ModularCalculatorInterface";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ Tommimon ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0b4dad01e546..7a262e0fc0aa 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9131,6 +9131,8 @@ self: super: with self; {
 
   moderngl-window = callPackage ../development/python-modules/moderngl-window { };
 
+  modularcalculator = callPackage ../development/python-modules/modularcalculator { };
+
   mohawk = callPackage ../development/python-modules/mohawk { };
 
   molbar = callPackage ../development/python-modules/molbar { };
