From: "Ali Rizvi" <perm-iterate-0b@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] ifuse: 1.1.4+date=2022-04-04 -> 1.1.4-unstable-2023-01-06
Date: Fri, 18 Oct 2024 16:05:24 +0000
Message-ID: <349567.patch.89d76370d2b2@nixpkgs.nixlore.dev>
In-Reply-To: <349567@nixpkgs.nixlore.dev>
References: <349567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349567/commits/89d76370d2b240aade4043831606fbf99c0cd54d
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/ifuse/default.nix | 41 +++++++++++++-----------
 1 file changed, 23 insertions(+), 18 deletions(-)

diff --git a/pkgs/tools/filesystems/ifuse/default.nix b/pkgs/tools/filesystems/ifuse/default.nix
index d8751f7b4eaf..0540ca47d233 100644
--- a/pkgs/tools/filesystems/ifuse/default.nix
+++ b/pkgs/tools/filesystems/ifuse/default.nix
@@ -1,24 +1,29 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, autoreconfHook
-, pkg-config
-, fuse
-, usbmuxd
-, libimobiledevice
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
+  fuse,
+  libimobiledevice,
+  usbmuxd,
+}:
+stdenv.mkDerivation (finalAttrs: {
   pname = "ifuse";
-  version = "1.1.4+date=2022-04-04";
+  version = "1.1.4-unstable-2023-01-06";
 
   src = fetchFromGitHub {
     owner = "libimobiledevice";
-    repo = pname;
-    rev = "6f5b8e410f9615b3369ca5eb5367745e13d83b92";
-    hash = "sha256-KbuJLS2BWua9DnhLv2KtsQObin0PQwXQwEdgi3lSAPk=";
+    repo = "ifuse";
+    rev = "814a0e38050850937debd697fcfe6eca3de1b66f";
+    hash = "sha256-bjd/47hzveEJIbuT/C8h+uzGFbXLHupEV/OOOAdNlsc=";
   };
 
+  passthru.updateScript = unstableGitUpdater { };
+
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
@@ -26,8 +31,8 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     fuse
-    usbmuxd
     libimobiledevice
+    usbmuxd
   ];
 
   meta = with lib; {
@@ -39,9 +44,9 @@ stdenv.mkDerivation rec {
       app, an app's documents folder or even the root filesystem on jailbroken
       devices.
     '';
-    license = licenses.lgpl21Plus;
+    license = licenses.lgpl21Only;
     platforms = platforms.unix;
-    maintainers = [ ];
+    maintainers = with maintainers; [ frontear ];
     mainProgram = "ifuse";
   };
-}
+})
