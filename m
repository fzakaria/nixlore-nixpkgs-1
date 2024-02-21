From: =?utf-8?q?Vojt=C4=9Bch_K=C3=A1n=C4=9B?= <vojtech.kane@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/stage-1: hint the existence of boot.debug1devices
Date: Wed, 21 Feb 2024 09:08:45 +0000
Message-ID: <290389.patch.18cfb23cfa6f@nixpkgs.nixlore.dev>
In-Reply-To: <290389@nixpkgs.nixlore.dev>
References: <290389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290389/commits/18cfb23cfa6f1bbf4ddee4ba4b76df8af36b5c48
X-GitHub-Login: vojta001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only do so if boot.debug1 was requested. While the issue is present in
most other reasons for fail function invocation, retrying with
boot.debug1devices won't help.
---
 nixos/modules/system/boot/stage-1-init.sh | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/modules/system/boot/stage-1-init.sh b/nixos/modules/system/boot/stage-1-init.sh
index 59cf1a47fb7f..525cf577096c 100644
--- a/nixos/modules/system/boot/stage-1-init.sh
+++ b/nixos/modules/system/boot/stage-1-init.sh
@@ -51,6 +51,10 @@ EOF
     cat <<EOF
   r) to reboot immediately
   *) to ignore the error and continue
+EOF
+    if [ -n "$debug1" ]; then cat <<EOF
+Keyboard drivers may not have been loaded. If the prompt does not react
+you can retry with boot.debug1devices
 EOF
 
     read -n 1 reply
@@ -214,6 +218,7 @@ for o in $(cat /proc/cmdline); do
             ;;
         boot.debug1|debug1) # stop right away
             allowShell=1
+            debug1=1
             fail
             ;;
         boot.debug1devices) # stop after loading modules and creating device nodes
