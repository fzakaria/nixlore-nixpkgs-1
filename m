From: "Malzoro" <bitbunny@skiff.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] fixed package structure
Date: Fri, 26 Jul 2024 08:49:26 +0000
Message-ID: <330121.patch.393ee3c4b80c@nixpkgs.nixlore.dev>
In-Reply-To: <330121@nixpkgs.nixlore.dev>
References: <330121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330121/commits/393ee3c4b80ca27729e5820e4e58046eb73a68be
X-GitHub-Login: algoatson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shellstorm-qt/package.nix     | 44 +++++++++++++++++++
 pkgs/tools/security/shellstorm-qt/default.nix | 44 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 44 insertions(+), 46 deletions(-)
 create mode 100644 pkgs/by-name/sh/shellstorm-qt/package.nix
 delete mode 100644 pkgs/tools/security/shellstorm-qt/default.nix

diff --git a/pkgs/by-name/sh/shellstorm-qt/package.nix b/pkgs/by-name/sh/shellstorm-qt/package.nix
new file mode 100644
index 000000000000..7a3ac72a8c0c
--- /dev/null
+++ b/pkgs/by-name/sh/shellstorm-qt/package.nix
@@ -0,0 +1,44 @@
+{ pkgs ? import <nixpkgs> {}
+, stdenv ? pkgs.stdenv
+, qtbase ? pkgs.qt6.qtbase
+, full ? pkgs.qt6.full
+, cmake ? pkgs.cmake
+, wrapQtAppsHook ? pkgs.qt6.wrapQtAppsHook
+, fetchFromGitHub ? pkgs.fetchFromGitHub
+}:
+
+stdenv.mkDerivation {
+  pname = "shellstorm-qt";
+  version = "1.0";
+
+  src = fetchFromGitHub {
+    owner = "algoatson";
+    repo = "shellstorm-qt";
+    rev = "b8bc420773fa08caa7846b75fb388b9fae6cd8ec"; # or another commit, tag, or branch
+    sha256 = "sha256-KbdqGVqOz8CLPBOGiC5qsOpLW4Rzoalnsl0l55afJ7s";
+  };
+
+  buildInputs = [
+    qtbase
+    full
+  ];
+
+  configurePhase = ''
+    cd src
+    cmake .
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    wrapQtAppsHook
+  ];
+
+  buildPhase = ''
+    cmake --build . --config Release
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp ./shellstorm-qt $out/bin/
+  '';
+}
diff --git a/pkgs/tools/security/shellstorm-qt/default.nix b/pkgs/tools/security/shellstorm-qt/default.nix
deleted file mode 100644
index 7a3ac72a8c0c..000000000000
--- a/pkgs/tools/security/shellstorm-qt/default.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{ pkgs ? import <nixpkgs> {}
-, stdenv ? pkgs.stdenv
-, qtbase ? pkgs.qt6.qtbase
-, full ? pkgs.qt6.full
-, cmake ? pkgs.cmake
-, wrapQtAppsHook ? pkgs.qt6.wrapQtAppsHook
-, fetchFromGitHub ? pkgs.fetchFromGitHub
-}:
-
-stdenv.mkDerivation {
-  pname = "shellstorm-qt";
-  version = "1.0";
-
-  src = fetchFromGitHub {
-    owner = "algoatson";
-    repo = "shellstorm-qt";
-    rev = "b8bc420773fa08caa7846b75fb388b9fae6cd8ec"; # or another commit, tag, or branch
-    sha256 = "sha256-KbdqGVqOz8CLPBOGiC5qsOpLW4Rzoalnsl0l55afJ7s";
-  };
-
-  buildInputs = [
-    qtbase
-    full
-  ];
-
-  configurePhase = ''
-    cd src
-    cmake .
-  '';
-
-  nativeBuildInputs = [
-    cmake
-    wrapQtAppsHook
-  ];
-
-  buildPhase = ''
-    cmake --build . --config Release
-  '';
-
-  installPhase = ''
-    mkdir -p $out/bin
-    cp ./shellstorm-qt $out/bin/
-  '';
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 264f3d546a00..c6e3e52685c6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -766,8 +766,6 @@ with pkgs;
 
   deviceTree = callPackage ../os-specific/linux/device-tree { };
 
-  shellstorm-qt = callPackage ../tools/security/shellstorm-qt { };
-
   enum4linux = callPackage ../tools/security/enum4linux { };
 
   enum4linux-ng = callPackage ../tools/security/enum4linux-ng { };
