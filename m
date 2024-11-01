From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] stopmotion: rename from linuxstopmotion
Date: Fri, 01 Nov 2024 18:43:31 +0000
Message-ID: <352955.patch.00c59acffdfd@nixpkgs.nixlore.dev>
In-Reply-To: <352955@nixpkgs.nixlore.dev>
References: <352955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352955/commits/00c59acffdfd5857a7ad7c7faa27120067db3c95
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream dropped the 'linux' prefix in newer versions. Take this
opportunity to move to the "by-name" hierarchy. (This also required
taking top-level qt5 as input.)
---
 .../video/linuxstopmotion/default.nix         | 52 -------------------
 pkgs/by-name/st/stopmotion/package.nix        | 48 +++++++++++++++++
 pkgs/top-level/aliases.nix                    |  2 +
 pkgs/top-level/all-packages.nix               |  2 -
 4 files changed, 50 insertions(+), 54 deletions(-)
 delete mode 100644 pkgs/applications/video/linuxstopmotion/default.nix
 create mode 100644 pkgs/by-name/st/stopmotion/package.nix

diff --git a/pkgs/applications/video/linuxstopmotion/default.nix b/pkgs/applications/video/linuxstopmotion/default.nix
deleted file mode 100644
index c8e72b471c68..000000000000
--- a/pkgs/applications/video/linuxstopmotion/default.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchgit,
-  pkg-config,
-  qmake,
-  qtbase,
-  qttools,
-  qtmultimedia,
-  libvorbis,
-  libtar,
-  libxml2,
-  wrapQtAppsHook,
-}:
-
-stdenv.mkDerivation rec {
-  version = "0.8.5";
-  pname = "linuxstopmotion";
-
-  src = fetchgit {
-    url = "https://git.code.sf.net/p/linuxstopmotion/code";
-    rev = version;
-    sha256 = "1612lkwsfzc59wvdj2zbj5cwsyw66bwn31jrzjrxvygxdh4ab069";
-  };
-
-  nativeBuildInputs = [
-    qmake
-    pkg-config
-    wrapQtAppsHook
-  ];
-  buildInputs = [
-    qtbase
-    qttools
-    qtmultimedia
-    libvorbis
-    libtar
-    libxml2
-  ];
-
-  postPatch = ''
-    substituteInPlace stopmotion.pro --replace '$$[QT_INSTALL_BINS]' '${lib.getDev qttools}/bin'
-  '';
-
-  meta = with lib; {
-    description = "Create stop-motion animation movies";
-    homepage = "http://linuxstopmotion.org/";
-    license = licenses.gpl2Plus;
-    platforms = platforms.linux;
-    maintainers = [ maintainers.bjornfor ];
-    mainProgram = "stopmotion";
-  };
-}
diff --git a/pkgs/by-name/st/stopmotion/package.nix b/pkgs/by-name/st/stopmotion/package.nix
new file mode 100644
index 000000000000..d3c9e67ce39d
--- /dev/null
+++ b/pkgs/by-name/st/stopmotion/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  stdenv,
+  fetchgit,
+  pkg-config,
+  qt5,
+  libvorbis,
+  libtar,
+  libxml2,
+}:
+
+stdenv.mkDerivation rec {
+  version = "0.8.5";
+  pname = "stopmotion";
+
+  src = fetchgit {
+    url = "https://git.code.sf.net/p/linuxstopmotion/code";
+    rev = version;
+    sha256 = "1612lkwsfzc59wvdj2zbj5cwsyw66bwn31jrzjrxvygxdh4ab069";
+  };
+
+  nativeBuildInputs = [
+    qt5.qmake
+    pkg-config
+    qt5.wrapQtAppsHook
+  ];
+  buildInputs = [
+    qt5.qtbase
+    qt5.qttools
+    qt5.qtmultimedia
+    libvorbis
+    libtar
+    libxml2
+  ];
+
+  postPatch = ''
+    substituteInPlace stopmotion.pro --replace '$$[QT_INSTALL_BINS]' '${lib.getDev qt5.qttools}/bin'
+  '';
+
+  meta = with lib; {
+    description = "Create stop-motion animation movies";
+    homepage = "http://linuxstopmotion.org/";
+    license = licenses.gpl2Plus;
+    platforms = platforms.linux;
+    maintainers = [ maintainers.bjornfor ];
+    mainProgram = "stopmotion";
+  };
+}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 394335eaee14..fe66608a4c1e 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -711,6 +711,8 @@ mapAliases {
   linuxPackages_testing_bcachefs = throw "'linuxPackages_testing_bcachefs' has been removed, please use 'linuxPackages_latest', any kernel version at least 6.7, or any other linux kernel with bcachefs support";
   linux_testing_bcachefs = throw "'linux_testing_bcachefs' has been removed, please use 'linux_latest', any kernel version at least 6.7, or any other linux kernel with bcachefs support";
 
+  linuxstopmotion = stopmotion; # Added 2024-11-01
+
   llvmPackages_git = (callPackages ../development/compilers/llvm { }).git;
 
   lld_9 = throw "lld_9 has been removed from nixpkgs"; # Added 2024-04-08
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a1f7c2b7d27e..5ec8498720ed 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -32277,8 +32277,6 @@ with pkgs;
     curses = ncurses;
   };
 
-  linuxstopmotion = libsForQt5.callPackage ../applications/video/linuxstopmotion { };
-
   sweethome3d = recurseIntoAttrs (
     (callPackage ../applications/misc/sweethome3d { }) //
     (callPackage ../applications/misc/sweethome3d/editors.nix {
