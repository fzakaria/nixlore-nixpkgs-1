From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/17] libretro-core-info: move to pkgs/by-name, format with nixfmt-rfc-style
Date: Sat, 23 Nov 2024 11:44:47 +0000
Message-ID: <358405.patch.e34cd11e1dce@nixpkgs.nixlore.dev>
In-Reply-To: <358405@nixpkgs.nixlore.dev>
References: <358405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358405/commits/e34cd11e1dce71f9f5696e261ffdd6aafb44d804
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/retroarch/cores.nix             |  1 -
 .../retroarch/libretro-core-info.nix          | 38 ------------------
 .../by-name/li/libretro-core-info/package.nix | 39 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 4 files changed, 39 insertions(+), 41 deletions(-)
 delete mode 100644 pkgs/applications/emulators/retroarch/libretro-core-info.nix
 create mode 100644 pkgs/by-name/li/libretro-core-info/package.nix

diff --git a/pkgs/applications/emulators/retroarch/cores.nix b/pkgs/applications/emulators/retroarch/cores.nix
index 61097042e33f..6db990141d88 100644
--- a/pkgs/applications/emulators/retroarch/cores.nix
+++ b/pkgs/applications/emulators/retroarch/cores.nix
@@ -1,7 +1,6 @@
 {
   lib,
   newScope,
-  fetchFromGitHub,
 }:
 
 lib.makeScope newScope (self: {
diff --git a/pkgs/applications/emulators/retroarch/libretro-core-info.nix b/pkgs/applications/emulators/retroarch/libretro-core-info.nix
deleted file mode 100644
index 3e11deb4b40f..000000000000
--- a/pkgs/applications/emulators/retroarch/libretro-core-info.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{ lib
-, stdenvNoCC
-, fetchFromGitHub
-, gitUpdater
-}:
-
-stdenvNoCC.mkDerivation rec {
-  pname = "libretro-core-info";
-  version = "1.19.0";
-
-  src = fetchFromGitHub {
-    owner = "libretro";
-    repo = "libretro-core-info";
-    rev = "v${version}";
-    hash = "sha256-dMMX9i2xPKay6BKC52fYxElcGSllHkSZyOXX/t3l6Io=";
-  };
-
-  makeFlags = [
-    "PREFIX=$(out)"
-    # By default install in $(PREFIX)/share/libretro/info
-    # that is not in RetroArch's core info path
-    "INSTALLDIR=$(PREFIX)/share/retroarch/cores"
-  ];
-
-  dontBuild = true;
-
-  passthru.updateScript = gitUpdater {
-    rev-prefix = "v";
-  };
-
-  meta = with lib; {
-    description = "Libretro's core info files";
-    homepage = "https://libretro.com";
-    license = licenses.mit;
-    maintainers = with maintainers; teams.libretro.members ++ [ ];
-    platforms = platforms.all;
-  };
-}
diff --git a/pkgs/by-name/li/libretro-core-info/package.nix b/pkgs/by-name/li/libretro-core-info/package.nix
new file mode 100644
index 000000000000..cf9e84832c73
--- /dev/null
+++ b/pkgs/by-name/li/libretro-core-info/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  gitUpdater,
+}:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "libretro-core-info";
+  version = "1.19.0";
+
+  src = fetchFromGitHub {
+    owner = "libretro";
+    repo = "libretro-core-info";
+    rev = "v${version}";
+    hash = "sha256-dMMX9i2xPKay6BKC52fYxElcGSllHkSZyOXX/t3l6Io=";
+  };
+
+  makeFlags = [
+    "PREFIX=$(out)"
+    # By default install in $(PREFIX)/share/libretro/info
+    # that is not in RetroArch's core info path
+    "INSTALLDIR=$(PREFIX)/share/retroarch/cores"
+  ];
+
+  dontBuild = true;
+
+  passthru.updateScript = gitUpdater {
+    rev-prefix = "v";
+  };
+
+  meta = with lib; {
+    description = "Libretro's core info files";
+    homepage = "https://libretro.com";
+    license = licenses.mit;
+    maintainers = with maintainers; teams.libretro.members ++ [ ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7543000e7961..e776a47db688 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1482,8 +1482,6 @@ with pkgs;
 
   libretro = recurseIntoAttrs (callPackage ../applications/emulators/retroarch/cores.nix { });
 
-  libretro-core-info = callPackage ../applications/emulators/retroarch/libretro-core-info.nix { };
-
   kodi-retroarch-advanced-launchers =
     callPackage ../applications/emulators/retroarch/kodi-advanced-launchers.nix { };
 
