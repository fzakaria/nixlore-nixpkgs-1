From: "Ali Rizvi" <perm-iterate-0b@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] ideviceinstaller: 1.1.1+date=2023-04-30 -> 1.1.1-unstable-2024-05-18
Date: Fri, 18 Oct 2024 16:05:26 +0000
Message-ID: <349567.patch.d3f71ea0a8b1@nixpkgs.nixlore.dev>
In-Reply-To: <349567@nixpkgs.nixlore.dev>
References: <349567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349567/commits/d3f71ea0a8b18b2110def8390bb4c73fd864337b
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/ideviceinstaller/default.nix | 46 ++++++++++++--------
 1 file changed, 27 insertions(+), 19 deletions(-)

diff --git a/pkgs/tools/misc/ideviceinstaller/default.nix b/pkgs/tools/misc/ideviceinstaller/default.nix
index 3071aab6d101..9c677e9e54ab 100644
--- a/pkgs/tools/misc/ideviceinstaller/default.nix
+++ b/pkgs/tools/misc/ideviceinstaller/default.nix
@@ -1,33 +1,38 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, autoreconfHook
-, pkg-config
-, usbmuxd
-, libimobiledevice
-, libzip
-}:
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  unstableGitUpdater,
+
+  autoreconfHook,
+  pkg-config,
 
-stdenv.mkDerivation rec {
+  libimobiledevice,
+  libzip,
+  usbmuxd,
+}:
+stdenv.mkDerivation (finalAttrs: {
   pname = "ideviceinstaller";
-  version = "1.1.1+date=2023-04-30";
+  version = "1.1.1-unstable-2024-05-18";
 
   src = fetchFromGitHub {
     owner = "libimobiledevice";
-    repo = pname;
-    rev = "71ec5eaa30d2780c2614b6b227a2229ea3aeb1e9";
-    hash = "sha256-YsQwAlt71vouYJzXl0P7b3fG/MfcwI947GtvN4g3/gM=";
+    repo = "ideviceinstaller";
+    rev = "1431d42b568ee78161a41ed02df0de60dc1439d6";
+    hash = "sha256-aXnh2ydukKILPhLv4eSu73IUEZhpin8abaw9e4UCTRk=";
   };
 
+  passthru.updateScript = unstableGitUpdater { };
+
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
   ];
 
   buildInputs = [
-    usbmuxd
     libimobiledevice
     libzip
+    usbmuxd
   ];
 
   # the package uses zip_get_num_entries, which is deprecated
@@ -36,7 +41,7 @@ stdenv.mkDerivation rec {
   ];
 
   preAutoreconf = ''
-    export RELEASE_VERSION=${version}
+    export RELEASE_VERSION=${finalAttrs.version}
   '';
 
   meta = with lib; {
@@ -47,9 +52,12 @@ stdenv.mkDerivation rec {
       of an iOS device allowing to install, upgrade, uninstall, archive, restore
       and enumerate installed or archived apps.
     '';
-    license = licenses.gpl2Plus;
+    license = licenses.gpl2Only;
     platforms = platforms.unix;
-    maintainers = with maintainers; [ aristid ];
+    maintainers = with maintainers; [
+      aristid
+      frontear
+    ];
     mainProgram = "ideviceinstaller";
   };
-}
+})
