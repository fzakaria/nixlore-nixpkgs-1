From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] noip: 2.1.9-1 -> 3.3.0
Date: Mon, 12 May 2025 17:03:30 +0000
Message-ID: <406501.patch.29faf4a363d0@nixpkgs.nixlore.dev>
In-Reply-To: <406501@nixpkgs.nixlore.dev>
References: <406501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406501/commits/29faf4a363d0c7dafa82c442af0f2d68d41a3705
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/noip/package.nix | 26 ++++++++++----------------
 1 file changed, 10 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/no/noip/package.nix b/pkgs/by-name/no/noip/package.nix
index a2eb079990ff..e34637688f5c 100644
--- a/pkgs/by-name/no/noip/package.nix
+++ b/pkgs/by-name/no/noip/package.nix
@@ -1,32 +1,26 @@
 {
   lib,
-  stdenv,
+  rustPlatform,
   fetchurl,
 }:
 
-stdenv.mkDerivation {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "noip";
-  version = "2.1.9-1";
+  version = "3.3.0";
 
   src = fetchurl {
-    url = "https://www.noip.com/client/linux/noip-duc-linux.tar.gz";
-    sha256 = "82b9bafab96a0c53b21aaef688bf70b3572e26217b5e2072bdb09da3c4a6f593";
+    url = "https://dmej8g5cpdyqd.cloudfront.net/downloads/noip-duc_${finalAttrs.version}.tar.gz";
+    hash = "sha256-e50Wv0dF4/8zp/z2Xp9x4YYWIbAcQ8U8OXoNAE/1ADA=";
   };
 
-  makeFlags = [ "PREFIX=\${out}" ];
-  installPhase = ''
-    mkdir -p $out/bin
-    cp noip2 $out/bin
-  '';
+  cargoHash = "sha256-IX1VrUvix50fFW9Pr6VxrpIhBBTkUuoNH+lXnA41I/4=";
 
-  enableParallelBuilding = true;
-
-  meta = with lib; {
+  meta = {
     description = "Dynamic DNS daemon for no-ip accounts";
     homepage = "http://noip.com/download?page=linux";
     license = lib.licenses.gpl2Plus;
     maintainers = [ lib.maintainers.iand675 ];
-    platforms = platforms.linux;
-    mainProgram = "noip2";
+    platforms = lib.platforms.linux;
+    mainProgram = "noip-duc";
   };
-}
+})
