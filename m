From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mkclean: 0.8.10 -> 0.9.0
Date: Fri, 09 May 2025 01:36:33 +0000
Message-ID: <405439.patch.41e7eec01c52@nixpkgs.nixlore.dev>
In-Reply-To: <405439@nixpkgs.nixlore.dev>
References: <405439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405439/commits/41e7eec01c52ea4a9e68a76b0943c885468a4c78
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mk/mkclean/package.nix | 38 +++++++++++------------------
 1 file changed, 14 insertions(+), 24 deletions(-)

diff --git a/pkgs/by-name/mk/mkclean/package.nix b/pkgs/by-name/mk/mkclean/package.nix
index 14eee4aa21e6..ef63e7af3f91 100644
--- a/pkgs/by-name/mk/mkclean/package.nix
+++ b/pkgs/by-name/mk/mkclean/package.nix
@@ -1,45 +1,35 @@
 {
-  dos2unix,
-  fetchurl,
   lib,
   stdenv,
+  fetchurl,
+  cmake,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "mkclean";
-  version = "0.8.10";
-
-  hardeningDisable = [ "format" ];
-  nativeBuildInputs = [ dos2unix ];
+  version = "0.9.0";
 
   src = fetchurl {
-    url = "mirror://sourceforge/matroska/${pname}-${version}.tar.bz2";
-    sha256 = "0zbpi4sm68zb20d53kbss93fv4aafhcmz7dsd0zdf01vj1r3wxwn";
+    url = "mirror://sourceforge/matroska/mkclean-${finalAttrs.version}.tar.bz2";
+    hash = "sha256-L1zcqw4Jtl+f74lJpV7wDuPdcA5LQFDiRdRCNH18w9s=";
   };
 
-  configurePhase = ''
-    dos2unix ./mkclean/configure.compiled
-    ./mkclean/configure.compiled
-  '';
+  nativeBuildInputs = [ cmake ];
 
-  buildPhase = ''
-    make -C mkclean
-  '';
+  hardeningDisable = [ "format" ];
 
-  installPhase = ''
-    mkdir -p $out/{bin,lib}
-    mv release/gcc_linux_*/*.* $out/lib
-    mv release/gcc_linux_*/* $out/bin
+  postInstall = ''
+    install -Dm0755 mkclean/mkclean $out/bin/mkclean
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Command line tool to clean and optimize Matroska (.mkv / .mka / .mks / .mk3d) and WebM (.webm / .weba) files that have already been muxed";
     homepage = "https://www.matroska.org";
-    license = licenses.bsdOriginal;
-    maintainers = with maintainers; [ cawilliamson ];
+    license = lib.licenses.bsdOriginal;
+    maintainers = with lib.maintainers; [ cawilliamson ];
     platforms = [
       "i686-linux"
       "x86_64-linux"
     ];
   };
-}
+})
