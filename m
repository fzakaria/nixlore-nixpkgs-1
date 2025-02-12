From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] i2pd: 2.55.0 -> 2.56.0
Date: Wed, 12 Feb 2025 04:41:28 +0000
Message-ID: <381356.patch.9c6cfa89d246@nixpkgs.nixlore.dev>
In-Reply-To: <381356@nixpkgs.nixlore.dev>
References: <381356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381356/commits/9c6cfa89d246dbf113501ea278e75280718b7125
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/i2/i2pd/package.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/i2/i2pd/package.nix b/pkgs/by-name/i2/i2pd/package.nix
index 643c4a86e17f..59a4f509feac 100644
--- a/pkgs/by-name/i2/i2pd/package.nix
+++ b/pkgs/by-name/i2/i2pd/package.nix
@@ -13,15 +13,20 @@
 
 stdenv.mkDerivation rec {
   pname = "i2pd";
-  version = "2.55.0";
+  version = "2.56.0";
 
   src = fetchFromGitHub {
     owner = "PurpleI2P";
-    repo = pname;
-    rev = version;
-    sha256 = "sha256-mdjt2+h+IWjHBRDUpx85ku6s6gKHjxUBuhv+gJK7QhU=";
+    repo = "i2pd";
+    tag = version;
+    hash = "sha256-URFLVMd1j/br+/isQytVjSVosMHn1SEwqg2VNxStD0A=";
   };
 
+  postPatch = lib.optionalString (!stdenv.hostPlatform.isx86) ''
+    substituteInPlace Makefile.osx \
+      --replace-fail "-msse" ""
+  '';
+
   buildInputs = [
     boost
     zlib
@@ -56,6 +61,5 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [ edwtjo ];
     platforms = platforms.unix;
     mainProgram = "i2pd";
-    broken = stdenv.hostPlatform.isDarwin;
   };
 }
