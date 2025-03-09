From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xmountains: 2.10 -> 2.11
Date: Sun, 09 Mar 2025 23:24:37 +0000
Message-ID: <388563.patch.5c71fd644710@nixpkgs.nixlore.dev>
In-Reply-To: <388563@nixpkgs.nixlore.dev>
References: <388563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388563/commits/5c71fd6447100aead3c5b709685034f38ec1f5b1
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xm/xmountains/package.nix | 28 +++++++++++++++-----------
 1 file changed, 16 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/xm/xmountains/package.nix b/pkgs/by-name/xm/xmountains/package.nix
index 4f242f712f3c..bb9e70d88f1c 100644
--- a/pkgs/by-name/xm/xmountains/package.nix
+++ b/pkgs/by-name/xm/xmountains/package.nix
@@ -2,36 +2,40 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  xorg,
+  xbitmaps,
+  libX11,
+  imake,
+  gccmakedep,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "xmountains";
-  version = "2.10";
+  version = "2.11";
 
   src = fetchFromGitHub {
     owner = "spbooth";
     repo = "xmountains";
-    rev = "aa3bcbfed228adf3fff0fe4295589f13fc194f0b";
-    sha256 = "0dx4n2y736lv04sj41cp1dw8n5zkw5gyd946a6zsiv0k796s9ra9";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-q2+aJ5ISoSXUW4BaAf9Qq/d+DEBSylceZNKKmN4SbQQ=";
   };
 
   buildInputs = [
-    xorg.xbitmaps
-    xorg.libX11
+    xbitmaps
+    libX11
   ];
-  nativeBuildInputs = with xorg; [
+
+  nativeBuildInputs = [
     imake
     gccmakedep
   ];
 
   installPhase = "install -Dm755 xmountains -t $out/bin";
 
-  meta = with lib; {
+  meta = {
     description = "X11 based fractal landscape generator";
     homepage = "https://spbooth.github.io/xmountains";
-    license = licenses.hpndSellVariant;
-    maintainers = with maintainers; [ djanatyn ];
+    license = lib.licenses.hpndSellVariant;
+    maintainers = with lib.maintainers; [ djanatyn ];
     mainProgram = "xmountains";
   };
-}
+})
