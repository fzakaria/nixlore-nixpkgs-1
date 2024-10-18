From: "Ali Rizvi" <perm-iterate-0b@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/12] idevicerestore: 1.0.0+date=2023-05-23 -> 1.0.0-unstable-2024-10-15
Date: Fri, 18 Oct 2024 16:05:28 +0000
Message-ID: <349567.patch.003340f0e11c@nixpkgs.nixlore.dev>
In-Reply-To: <349567@nixpkgs.nixlore.dev>
References: <349567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349567/commits/003340f0e11c02153dd5bc7092880c4d38330fc9
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/idevicerestore/default.nix | 52 +++++++++++++---------
 1 file changed, 31 insertions(+), 21 deletions(-)

diff --git a/pkgs/tools/misc/idevicerestore/default.nix b/pkgs/tools/misc/idevicerestore/default.nix
index 55fa9fcda8ba..b0820f099498 100644
--- a/pkgs/tools/misc/idevicerestore/default.nix
+++ b/pkgs/tools/misc/idevicerestore/default.nix
@@ -1,26 +1,32 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, autoreconfHook
-, pkg-config
-, curl
-, libimobiledevice
-, libirecovery
-, libzip
-, libusbmuxd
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
+  curl,
+  libimobiledevice,
+  libirecovery,
+  libtatsu,
+  libusbmuxd,
+  libzip,
+}:
+stdenv.mkDerivation (finalAttrs: {
   pname = "idevicerestore";
-  version = "1.0.0+date=2023-05-23";
+  version = "1.0.0-unstable-2024-10-15";
 
   src = fetchFromGitHub {
     owner = "libimobiledevice";
-    repo = pname;
-    rev = "609f7f058487596597e8e742088119fdd46729df";
-    hash = "sha256-VXtXAitPC1+pxZlkGBg+u6yYhyM/jVpSgDO/6dXh5V4=";
+    repo = "idevicerestore";
+    rev = "151c680feb6a0775d1b979dbdfca2ac6fdfc8cad";
+    hash = "sha256-6a6bRW3nquzlxfA4yDEN3GAyn7JSPRwzKCGK6zLSrAE=";
   };
 
+  passthru.updateScript = unstableGitUpdater { };
+
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
@@ -30,15 +36,16 @@ stdenv.mkDerivation rec {
     curl
     libimobiledevice
     libirecovery
-    libzip
+    libtatsu
     libusbmuxd
+    libzip
     # Not listing other dependencies specified in
     # https://github.com/libimobiledevice/idevicerestore/blob/8a882038b2b1e022fbd19eaf8bea51006a373c06/README#L20
     # because they are inherited `libimobiledevice`.
   ];
 
   preAutoreconf = ''
-    export RELEASE_VERSION=${version}
+    export RELEASE_VERSION=${finalAttrs.version}
   '';
 
   meta = with lib; {
@@ -58,9 +65,12 @@ stdenv.mkDerivation rec {
 
       This will download and restore a device to the latest firmware available.
     '';
-    license = licenses.lgpl21Plus;
+    license = licenses.lgpl3Only;
     platforms = platforms.unix;
-    maintainers = with maintainers; [ nh2 ];
+    maintainers = with maintainers; [
+      frontear
+      nh2
+    ];
     mainProgram = "idevicerestore";
   };
-}
+})
