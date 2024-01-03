From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fypp: move python application out of python-modules, refactor
Date: Wed, 03 Jan 2024 01:45:16 +0000
Message-ID: <278394.patch.ce11a6fb356d@nixpkgs.nixlore.dev>
In-Reply-To: <278394@nixpkgs.nixlore.dev>
References: <278394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278394/commits/ce11a6fb356d716ac5d8add14160c7ed49fbb756
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fy/fypp/package.nix              | 23 +++++++++++++++++++
 .../python-modules/fypp/default.nix           | 21 -----------------
 pkgs/top-level/all-packages.nix               |  2 --
 3 files changed, 23 insertions(+), 23 deletions(-)
 create mode 100644 pkgs/by-name/fy/fypp/package.nix
 delete mode 100644 pkgs/development/python-modules/fypp/default.nix

diff --git a/pkgs/by-name/fy/fypp/package.nix b/pkgs/by-name/fy/fypp/package.nix
new file mode 100644
index 000000000000..7785b67eda26
--- /dev/null
+++ b/pkgs/by-name/fy/fypp/package.nix
@@ -0,0 +1,23 @@
+{ lib, fetchFromGitHub, python3 }:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "fypp";
+  version = "3.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "aradi";
+    repo = pname;
+    rev = version;
+    hash = "sha256-MgGVlOqOIrIVoDfBMVpFLT26mhYndxans2hfo/+jdoA=";
+  };
+
+  nativeBuildInputs = [ python3.pkgs.setuptools ];
+
+  meta = with lib; {
+    description = "Python powered Fortran preprocessor";
+    homepage = "https://github.com/aradi/fypp";
+    license = licenses.gpl3Only;
+    maintainers = [ maintainers.sheepforce ];
+  };
+}
diff --git a/pkgs/development/python-modules/fypp/default.nix b/pkgs/development/python-modules/fypp/default.nix
deleted file mode 100644
index 0303f517cad5..000000000000
--- a/pkgs/development/python-modules/fypp/default.nix
+++ /dev/null
@@ -1,21 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, buildPythonApplication }:
-
-buildPythonApplication rec {
-  pname = "fypp";
-  version = "3.2";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "aradi";
-    repo = pname;
-    rev = version;
-    hash = "sha256-MgGVlOqOIrIVoDfBMVpFLT26mhYndxans2hfo/+jdoA=";
-  };
-
-  meta = with lib; {
-    description = "Python powered Fortran preprocessor";
-    homepage = "https://github.com/aradi/fypp";
-    license = licenses.gpl3Only;
-    maintainers = [ maintainers.sheepforce ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index defcb00e9c37..86c46c02bd47 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23955,8 +23955,6 @@ with pkgs;
 
   toml-f = callPackage ../development/libraries/toml-f { };
 
-  fypp = python3Packages.callPackage ../development/python-modules/fypp { };
-
   dbcsr = callPackage ../development/libraries/science/math/dbcsr { };
 
   taco = callPackage ../development/libraries/taco { };
