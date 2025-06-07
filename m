From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] alsa-ucm-conf: 1.2.12 -> 1.2.14
Date: Sat, 07 Jun 2025 18:55:42 +0000
Message-ID: <414818.patch.f7cb50a2fb56@nixpkgs.nixlore.dev>
In-Reply-To: <414818@nixpkgs.nixlore.dev>
References: <414818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414818/commits/f7cb50a2fb56f6d328ecf3045e9c7fae3baaf696
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alsa-ucm-conf/package.nix | 19 ++++---------------
 1 file changed, 4 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/al/alsa-ucm-conf/package.nix b/pkgs/by-name/al/alsa-ucm-conf/package.nix
index ea27eed8fbc6..e250448adf76 100644
--- a/pkgs/by-name/al/alsa-ucm-conf/package.nix
+++ b/pkgs/by-name/al/alsa-ucm-conf/package.nix
@@ -9,11 +9,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "alsa-ucm-conf";
-  version = "1.2.12";
+  version = "1.2.14";
 
   src = fetchurl {
     url = "mirror://alsa/lib/alsa-ucm-conf-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-Fo58BUm3v4mRCS+iv7kDYx33edxMQ+6PQnf8t3LYwDU=";
+    hash = "sha256-MumAn1ktkrl4qhAy41KTwzuNDx7Edfk3Aiw+6aMGnCE=";
   };
 
   dontBuild = true;
@@ -25,21 +25,10 @@ stdenv.mkDerivation (finalAttrs: {
       substituteInPlace ucm2/lib/card-init.conf \
         --replace-fail "/bin/rm" "${coreutils}/bin/rm" \
         --replace-fail "/bin/mkdir" "${coreutils}/bin/mkdir"
-
-      files=(
-          "ucm2/HDA/HDA.conf"
-          "ucm2/codecs/rt715/init.conf"
-          "ucm2/codecs/rt715-sdca/init.conf"
-          "ucm2/Intel/cht-bsw-rt5672/cht-bsw-rt5672.conf"
-          "ucm2/Intel/bytcr-rt5640/bytcr-rt5640.conf"
-      )
-
     ''
     + lib.optionalString stdenv.hostPlatform.isLinux ''
-      for file in "''${files[@]}"; do
-          substituteInPlace "$file" \
-              --replace-fail '/sbin/modprobe' '${kmod}/bin/modprobe'
-      done
+      substituteInPlace ucm2/common/ctl/led.conf \
+        --replace-fail '/sbin/modprobe' '${kmod}/bin/modprobe'
     ''
     + ''
 
