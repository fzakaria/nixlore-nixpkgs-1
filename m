From: "Michael Bishop" <cleverca22@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/20] make uclibc a split output package
Date: Tue, 07 May 2024 17:20:12 +0000
Message-ID: <309896.patch.cad5fcd91676@nixpkgs.nixlore.dev>
In-Reply-To: <309896@nixpkgs.nixlore.dev>
References: <309896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309896/commits/cad5fcd9167644ce9876a4f4e40eb988df2512ee
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uc/uclibc-ng/package.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/uc/uclibc-ng/package.nix b/pkgs/by-name/uc/uclibc-ng/package.nix
index ca5ea0a3459e..e897cf768fb5 100644
--- a/pkgs/by-name/uc/uclibc-ng/package.nix
+++ b/pkgs/by-name/uc/uclibc-ng/package.nix
@@ -89,6 +89,8 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "uclibc-ng";
   version = "1.0.47";
 
+  outputs = [ "out" "dev" ];
+
   src = fetchurl {
     #url = "https://downloads.uclibc-ng.org/releases/${finalAttrs.version}/uClibc-ng-${finalAttrs.version}.tar.xz";
     url = "https://github.com/wbx-github/uclibc-ng/archive/70eea5e0f753483dccaabf2ac7ce5b6ef7e8e851.tar.gz";
@@ -133,7 +135,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   # `make libpthread/nptl/sysdeps/unix/sysv/linux/lowlevelrwlock.h`:
   # error: bits/sysnum.h: No such file or directory
-  enableParallelBuilding = false;
+  enableParallelBuilding = true;
 
   installPhase = ''
     runHook preInstall
@@ -144,9 +146,13 @@ stdenv.mkDerivation (finalAttrs: {
     # libpthread.so may not exist, so I do || true
     sed -i s@/lib/@$out/lib/@g $out/lib/libc.so $out/lib/libpthread.so || true
 
-    cp .config $out/
+    mkdir -p $dev/lib/
+    cp .config $dev/
     ls -ltrh lib/
     cp -va lib/ld-uClibc* $out/lib/
+
+    #mv $out/lib/*.{o,a} $dev/lib/
+
     ln -sv crt1.o $out/lib/Scrt1.o
 
     runHook postInstall
