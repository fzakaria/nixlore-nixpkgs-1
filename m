From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apt-cacher-ng: 3.7.4 -> 3.7.5
Date: Sun, 29 Dec 2024 06:15:20 +0000
Message-ID: <369010.patch.59d2d1f2010e@nixpkgs.nixlore.dev>
In-Reply-To: <369010@nixpkgs.nixlore.dev>
References: <369010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369010/commits/59d2d1f2010e307cfeb9cd232a50a6ffe56cc3f4
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apt-cacher-ng/package.nix | 27 ++++++++---------------
 1 file changed, 9 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/ap/apt-cacher-ng/package.nix b/pkgs/by-name/ap/apt-cacher-ng/package.nix
index f3dbb4fe8266..150bc4d7c157 100644
--- a/pkgs/by-name/ap/apt-cacher-ng/package.nix
+++ b/pkgs/by-name/ap/apt-cacher-ng/package.nix
@@ -17,24 +17,15 @@
   c-ares,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "apt-cacher-ng";
-  version = "3.7.4";
+  version = "3.7.5";
 
   src = fetchurl {
-    url = "mirror://debian/pool/main/a/apt-cacher-ng/apt-cacher-ng_${version}.orig.tar.xz";
-    sha256 = "0pwsj9rf6a6q7cnfbpcrfq2gjcy7sylqzqqr49g2zi39lrrh8533";
+    url = "mirror://debian/pool/main/a/apt-cacher-ng/apt-cacher-ng_${finalAttrs.version}.orig.tar.xz";
+    hash = "sha256-LkiH1ocDljNJkqzNMx4Sy6ht/vhXUy9hC7BjWo4ykA0=";
   };
 
-  patches = [
-    # this patch fixes the build for glibc >= 2.38
-    (fetchpatch {
-      name = "strlcpy-glibc238.patch";
-      url = "https://bugs.debian.org/cgi-bin/bugreport.cgi?att=0;bug=1052360;msg=10";
-      hash = "sha256-uhQj+ZcHCV36Tm0pF/+JG59bSaRdTZCrMcKL3YhZTk8=";
-    })
-  ];
-
   nativeBuildInputs = [
     cmake
     doxygen
@@ -52,12 +43,12 @@ stdenv.mkDerivation rec {
     c-ares
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Caching proxy specialized for Linux distribution files";
     mainProgram = "apt-cacher-ng";
     homepage = "https://www.unix-ag.uni-kl.de/~bloch/acng/";
-    license = licenses.bsdOriginal;
-    platforms = platforms.linux;
-    maintainers = [ maintainers.makefu ];
+    license = lib.licenses.bsdOriginal;
+    platforms = lib.platforms.linux;
+    maintainers = [ lib.maintainers.makefu ];
   };
-}
+})
