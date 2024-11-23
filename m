From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/17] retroarch-assets: move to pkgs/by-name, format with nixfmt-rfc-style
Date: Sat, 23 Nov 2024 11:44:48 +0000
Message-ID: <358405.patch.1a6115afb561@nixpkgs.nixlore.dev>
In-Reply-To: <358405@nixpkgs.nixlore.dev>
References: <358405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358405/commits/1a6115afb56189cc573bfbb2b1c9ed87551529ea
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/retroarch/retroarch-assets.nix  | 38 ------------------
 pkgs/by-name/re/retroarch-assets/package.nix  | 39 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 39 insertions(+), 40 deletions(-)
 delete mode 100644 pkgs/applications/emulators/retroarch/retroarch-assets.nix
 create mode 100644 pkgs/by-name/re/retroarch-assets/package.nix

diff --git a/pkgs/applications/emulators/retroarch/retroarch-assets.nix b/pkgs/applications/emulators/retroarch/retroarch-assets.nix
deleted file mode 100644
index 5b0dc2f882f2..000000000000
--- a/pkgs/applications/emulators/retroarch/retroarch-assets.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{ lib
-, stdenvNoCC
-, fetchFromGitHub
-, unstableGitUpdater
-}:
-
-stdenvNoCC.mkDerivation {
-  pname = "retroarch-assets";
-  version = "1.19.0-unstable-2024-10-19";
-
-  src = fetchFromGitHub {
-    owner = "libretro";
-    repo = "retroarch-assets";
-    rev = "19d9ff76710dafa6dcb32c3e707b09a787798e26";
-    hash = "sha256-mT22FkfSRtPFqRatX7szPf25v84TxYXrKKh7aLuvoiA=";
-  };
-
-  makeFlags = [
-    "PREFIX=$(out)"
-    # By default install in $(PREFIX)/share/libretro/assets
-    # that is not in RetroArch's assets path
-    "INSTALLDIR=$(PREFIX)/share/retroarch/assets"
-  ];
-
-  dontBuild = true;
-
-  passthru.updateScript = unstableGitUpdater {
-    tagPrefix = "v";
-  };
-
-  meta = with lib; {
-    description = "Assets needed for RetroArch";
-    homepage = "https://libretro.com";
-    license = licenses.mit;
-    maintainers = with maintainers; teams.libretro.members ++ [ ];
-    platforms = platforms.all;
-  };
-}
diff --git a/pkgs/by-name/re/retroarch-assets/package.nix b/pkgs/by-name/re/retroarch-assets/package.nix
new file mode 100644
index 000000000000..dd48b0f49381
--- /dev/null
+++ b/pkgs/by-name/re/retroarch-assets/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  unstableGitUpdater,
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "retroarch-assets";
+  version = "1.19.0-unstable-2024-10-19";
+
+  src = fetchFromGitHub {
+    owner = "libretro";
+    repo = "retroarch-assets";
+    rev = "19d9ff76710dafa6dcb32c3e707b09a787798e26";
+    hash = "sha256-mT22FkfSRtPFqRatX7szPf25v84TxYXrKKh7aLuvoiA=";
+  };
+
+  makeFlags = [
+    "PREFIX=$(out)"
+    # By default install in $(PREFIX)/share/libretro/assets
+    # that is not in RetroArch's assets path
+    "INSTALLDIR=$(PREFIX)/share/retroarch/assets"
+  ];
+
+  dontBuild = true;
+
+  passthru.updateScript = unstableGitUpdater {
+    tagPrefix = "v";
+  };
+
+  meta = with lib; {
+    description = "Assets needed for RetroArch";
+    homepage = "https://libretro.com";
+    license = licenses.mit;
+    maintainers = with maintainers; teams.libretro.members ++ [ ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e776a47db688..70de999c1ba1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1476,8 +1476,6 @@ with pkgs;
     };
   };
 
-  retroarch-assets = callPackage ../applications/emulators/retroarch/retroarch-assets.nix { };
-
   retroarch-joypad-autoconfig = callPackage ../applications/emulators/retroarch/retroarch-joypad-autoconfig.nix { };
 
   libretro = recurseIntoAttrs (callPackage ../applications/emulators/retroarch/cores.nix { });
