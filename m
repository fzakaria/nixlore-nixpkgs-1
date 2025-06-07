From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] alsa-ucm-conf: Build using stdenvNoCC
Date: Sat, 07 Jun 2025 18:55:43 +0000
Message-ID: <414818.patch.eb11defad7ff@nixpkgs.nixlore.dev>
In-Reply-To: <414818@nixpkgs.nixlore.dev>
References: <414818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414818/commits/eb11defad7ffc4724a3ac4308cc2c970aaa9a397
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alsa-ucm-conf/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/al/alsa-ucm-conf/package.nix b/pkgs/by-name/al/alsa-ucm-conf/package.nix
index e250448adf76..32d683877c74 100644
--- a/pkgs/by-name/al/alsa-ucm-conf/package.nix
+++ b/pkgs/by-name/al/alsa-ucm-conf/package.nix
@@ -2,12 +2,12 @@
   directoryListingUpdater,
   fetchurl,
   lib,
-  stdenv,
+  stdenvNoCC,
   coreutils,
   kmod,
 }:
 
-stdenv.mkDerivation (finalAttrs: {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "alsa-ucm-conf";
   version = "1.2.14";
 
@@ -26,7 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
         --replace-fail "/bin/rm" "${coreutils}/bin/rm" \
         --replace-fail "/bin/mkdir" "${coreutils}/bin/mkdir"
     ''
-    + lib.optionalString stdenv.hostPlatform.isLinux ''
+    + lib.optionalString stdenvNoCC.hostPlatform.isLinux ''
       substituteInPlace ucm2/common/ctl/led.conf \
         --replace-fail '/sbin/modprobe' '${kmod}/bin/modprobe'
     ''
