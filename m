From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] edir: migrate to by-name
Date: Sun, 28 Apr 2024 03:25:28 +0000
Message-ID: <307387.patch.3da3c57c21db@nixpkgs.nixlore.dev>
In-Reply-To: <307387@nixpkgs.nixlore.dev>
References: <307387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307387/commits/3da3c57c21db29d83aa224d5ec52c62d881afce2
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ed/edir/package.nix | 29 +++++++++++++++++++++++++++++
 pkgs/tools/misc/edir/default.nix | 29 -----------------------------
 pkgs/top-level/all-packages.nix  |  2 --
 3 files changed, 29 insertions(+), 31 deletions(-)
 create mode 100644 pkgs/by-name/ed/edir/package.nix
 delete mode 100644 pkgs/tools/misc/edir/default.nix

diff --git a/pkgs/by-name/ed/edir/package.nix b/pkgs/by-name/ed/edir/package.nix
new file mode 100644
index 000000000000..3ca072e8a245
--- /dev/null
+++ b/pkgs/by-name/ed/edir/package.nix
@@ -0,0 +1,29 @@
+{ lib, python3Packages, fetchPypi }:
+
+python3Packages.buildPythonApplication rec {
+  pname = "edir";
+  version = "2.28";
+  format = "pyproject";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-tQomMXmqOFHxxWjs1fOzh61JIs7TI6MIXK3Y6Cs/MZA=";
+  };
+
+  nativeBuildInputs = with python3Packages; [
+    setuptools-scm
+  ];
+
+  propagatedBuildInputs = with python3Packages; [
+    platformdirs
+  ];
+
+  meta = with lib; {
+    description = "Program to rename and remove files and directories using your editor";
+    homepage = "https://github.com/bulletmark/edir";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ guyonvarch ];
+    platforms = platforms.all;
+    mainProgram = "edir";
+  };
+}
diff --git a/pkgs/tools/misc/edir/default.nix b/pkgs/tools/misc/edir/default.nix
deleted file mode 100644
index 3ca072e8a245..000000000000
--- a/pkgs/tools/misc/edir/default.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{ lib, python3Packages, fetchPypi }:
-
-python3Packages.buildPythonApplication rec {
-  pname = "edir";
-  version = "2.28";
-  format = "pyproject";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "sha256-tQomMXmqOFHxxWjs1fOzh61JIs7TI6MIXK3Y6Cs/MZA=";
-  };
-
-  nativeBuildInputs = with python3Packages; [
-    setuptools-scm
-  ];
-
-  propagatedBuildInputs = with python3Packages; [
-    platformdirs
-  ];
-
-  meta = with lib; {
-    description = "Program to rename and remove files and directories using your editor";
-    homepage = "https://github.com/bulletmark/edir";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ guyonvarch ];
-    platforms = platforms.all;
-    mainProgram = "edir";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index eaa23105da40..4530f9817561 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7574,8 +7574,6 @@ with pkgs;
 
   edid-generator = callPackage ../tools/misc/edid-generator { };
 
-  edir = callPackage ../tools/misc/edir { };
-
   editres = callPackage ../tools/graphics/editres { };
 
   edit = callPackage ../applications/editors/edit { };
