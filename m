From: "Moritz Angermann" <moritz.angermann@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] androidndk-pkgs: do not force armv4t for armv7a
Date: Fri, 28 Feb 2025 03:52:38 +0000
Message-ID: <385722.patch.37b40409fde8@nixpkgs.nixlore.dev>
In-Reply-To: <385722@nixpkgs.nixlore.dev>
References: <385722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385722/commits/37b40409fde84c7020ca338b6e20aafe523790e7
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Passing `arm-linux-androideabi` as `-target` will cause clang to assume `armv4t` instead of `armv7a` and subsequently inject all kinds of builtins into the produced code. However the necessary polyfills for the builtins do not exist in any of the shipped libraries. E.g. `__sync_val_compare_and_swap_1`
---
 pkgs/development/androidndk-pkgs/androidndk-pkgs.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix b/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix
index ee9c6857afc3..0ac73b119028 100644
--- a/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix
+++ b/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix
@@ -156,7 +156,11 @@ rec {
       echo "-D__ANDROID_API__=${stdenv.targetPlatform.androidSdkVersion}" >> $out/nix-support/cc-cflags
       # Android needs executables linked with -pie since version 5.0
       # Use -fPIC for compilation, and link with -pie if no -shared flag used in ldflags
-      echo "-target ${targetInfo.triple} -fPIC" >> $out/nix-support/cc-cflags
+      if [ ${targetInfo.triple} == arm-linux-androideabi ]; then
+        echo "-target armv7a-linux-androideabi -fPIC" >> $out/nix-support/cc-cflags
+      else
+        echo "-target ${targetInfo.triple} -fPIC" >> $out/nix-support/cc-cflags
+      fi
       echo "-z,noexecstack -z,relro -z,now -z,muldefs" >> $out/nix-support/cc-ldflags
       echo 'expandResponseParams "$@"' >> $out/nix-support/add-flags.sh
       echo 'if [[ ! (" ''${params[@]} " =~ " -shared ") && ! (" ''${params[@]} " =~ " -no-pie ") ]]; then NIX_LDFLAGS_${suffixSalt}+=" -pie"; fi' >> $out/nix-support/add-flags.sh
