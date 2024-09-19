From: "Ali Rizvi" <perm-iterate-0b@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/13] ifuse: 1.1.4+date=2022-04-04 -> 1.1.4-unstable-2023-01-06
Date: Thu, 19 Sep 2024 00:17:55 +0000
Message-ID: <342912.patch.b0d1d549aef0@nixpkgs.nixlore.dev>
In-Reply-To: <342912@nixpkgs.nixlore.dev>
References: <342912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342912/commits/b0d1d549aef0196d04a11f064d656994612f37df
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/ifuse/default.nix | 30 ++++++++++++------------
 1 file changed, 15 insertions(+), 15 deletions(-)

diff --git a/pkgs/tools/filesystems/ifuse/default.nix b/pkgs/tools/filesystems/ifuse/default.nix
index d8751f7b4eaf..0ddf11705592 100644
--- a/pkgs/tools/filesystems/ifuse/default.nix
+++ b/pkgs/tools/filesystems/ifuse/default.nix
@@ -1,22 +1,22 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, autoreconfHook
-, pkg-config
-, fuse
-, usbmuxd
-, libimobiledevice
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+  pkg-config,
+  fuse,
+  usbmuxd,
+  libimobiledevice,
 }:
-
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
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
 
   nativeBuildInputs = [
@@ -41,7 +41,7 @@ stdenv.mkDerivation rec {
     '';
     license = licenses.lgpl21Plus;
     platforms = platforms.unix;
-    maintainers = [ ];
+    maintainers = with maintainers; [ frontear ];
     mainProgram = "ifuse";
   };
 }
