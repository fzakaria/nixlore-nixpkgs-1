From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mathmod: move to pkgs/by-name
Date: Sun, 29 Sep 2024 22:42:54 +0000
Message-ID: <345378.patch.5fd94c39d46b@nixpkgs.nixlore.dev>
In-Reply-To: <345378@nixpkgs.nixlore.dev>
References: <345378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345378/commits/5fd94c39d46bf68843b0ba090e4ba0ff04afce74
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/math/mathmod/default.nix          | 34 -----------------
 .../science/math/mathmod/fix-paths.patch      | 14 -------
 pkgs/by-name/ma/mathmod/fix-paths.patch       | 14 +++++++
 pkgs/by-name/ma/mathmod/package.nix           | 38 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 5 files changed, 52 insertions(+), 50 deletions(-)
 delete mode 100644 pkgs/applications/science/math/mathmod/default.nix
 delete mode 100644 pkgs/applications/science/math/mathmod/fix-paths.patch
 create mode 100644 pkgs/by-name/ma/mathmod/fix-paths.patch
 create mode 100644 pkgs/by-name/ma/mathmod/package.nix

diff --git a/pkgs/applications/science/math/mathmod/default.nix b/pkgs/applications/science/math/mathmod/default.nix
deleted file mode 100644
index dd85d0678492..000000000000
--- a/pkgs/applications/science/math/mathmod/default.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{ lib
-, mkDerivation
-, fetchFromGitHub
-, qmake
-}:
-
-mkDerivation {
-  pname = "mathmod";
-  version = "11.1-unstable-2024-01-26";
-
-  src = fetchFromGitHub {
-    owner = "parisolab";
-    repo = "mathmod";
-    rev = "24d03a04c17363520ae7cf077e72a7b8684eb6fd";
-    hash = "sha256-HiqHssPGqYEVZWchZRj4rFPc+xNVZk1ryl5qvFC2BmQ=";
-  };
-
-  patches = [ ./fix-paths.patch ];
-
-  postPatch = ''
-    substituteInPlace MathMod.pro --subst-var out
-  '';
-
-  nativeBuildInputs = [ qmake ];
-
-  meta = {
-    description = "Mathematical modelling software";
-    homepage = "https://github.com/parisolab/mathmod";
-    license = lib.licenses.gpl2Plus;
-    mainProgram = "MathMod";
-    maintainers = with lib.maintainers; [ tomasajt ];
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/applications/science/math/mathmod/fix-paths.patch b/pkgs/applications/science/math/mathmod/fix-paths.patch
deleted file mode 100644
index b65b107882ee..000000000000
--- a/pkgs/applications/science/math/mathmod/fix-paths.patch
+++ /dev/null
@@ -1,14 +0,0 @@
-diff --git a/MathMod.pro b/MathMod.pro
-index 2e2fbf1..bb8f8bd 100644
---- a/MathMod.pro
-+++ b/MathMod.pro
-@@ -63,7 +63,5 @@ OTHER_FILES     += \
-                 mathmodcollection.js \
-                 mathmodconfig.js
- # install
--target.path    = $TARGET
--sources.files  = $$SOURCES $$HEADERS $$RESOURCES $$FORMS mathmod.pro
--sources.path   = $TARGET
--INSTALLS      += target sources
-+target.path    = @out@/bin
-+INSTALLS      += target
diff --git a/pkgs/by-name/ma/mathmod/fix-paths.patch b/pkgs/by-name/ma/mathmod/fix-paths.patch
new file mode 100644
index 000000000000..b65b107882ee
--- /dev/null
+++ b/pkgs/by-name/ma/mathmod/fix-paths.patch
@@ -0,0 +1,14 @@
+diff --git a/MathMod.pro b/MathMod.pro
+index 2e2fbf1..bb8f8bd 100644
+--- a/MathMod.pro
++++ b/MathMod.pro
+@@ -63,7 +63,5 @@ OTHER_FILES     += \
+                 mathmodcollection.js \
+                 mathmodconfig.js
+ # install
+-target.path    = $TARGET
+-sources.files  = $$SOURCES $$HEADERS $$RESOURCES $$FORMS mathmod.pro
+-sources.path   = $TARGET
+-INSTALLS      += target sources
++target.path    = @out@/bin
++INSTALLS      += target
diff --git a/pkgs/by-name/ma/mathmod/package.nix b/pkgs/by-name/ma/mathmod/package.nix
new file mode 100644
index 000000000000..6f4490e28df6
--- /dev/null
+++ b/pkgs/by-name/ma/mathmod/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  libsForQt5,
+}:
+
+stdenv.mkDerivation {
+  pname = "mathmod";
+  version = "11.1-unstable-2024-01-26";
+
+  src = fetchFromGitHub {
+    owner = "parisolab";
+    repo = "mathmod";
+    rev = "24d03a04c17363520ae7cf077e72a7b8684eb6fd";
+    hash = "sha256-HiqHssPGqYEVZWchZRj4rFPc+xNVZk1ryl5qvFC2BmQ=";
+  };
+
+  patches = [ ./fix-paths.patch ];
+
+  postPatch = ''
+    substituteInPlace MathMod.pro --subst-var out
+  '';
+
+  nativeBuildInputs = with libsForQt5; [
+    qmake
+    wrapQtAppsHook
+  ];
+
+  meta = {
+    description = "Mathematical modelling software";
+    homepage = "https://github.com/parisolab/mathmod";
+    license = lib.licenses.gpl2Plus;
+    mainProgram = "MathMod";
+    maintainers = with lib.maintainers; [ tomasajt ];
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1b8abbdc9443..4885b0881fe0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -36487,8 +36487,6 @@ with pkgs;
     cudaSupport = true;
   };
 
-  mathmod = libsForQt5.callPackage ../applications/science/math/mathmod { };
-
   metis = callPackage ../development/libraries/science/math/metis { };
 
   nauty = callPackage ../applications/science/math/nauty { };
