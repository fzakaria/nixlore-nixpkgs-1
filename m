From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] adns: remove `with lib;`
Date: Mon, 11 Nov 2024 10:17:42 +0000
Message-ID: <355171.patch.9a071c952059@nixpkgs.nixlore.dev>
In-Reply-To: <355171@nixpkgs.nixlore.dev>
References: <355171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355171/commits/9a071c952059168b1d4b4a00f71de76012e0b64e
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ad/adns/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ad/adns/package.nix b/pkgs/by-name/ad/adns/package.nix
index f956cea6be2a..9deede12da33 100644
--- a/pkgs/by-name/ad/adns/package.nix
+++ b/pkgs/by-name/ad/adns/package.nix
@@ -54,11 +54,10 @@ stdenv.mkDerivation (finalAttrs: {
     rev-prefix = "adns-";
   };
 
-  meta = with lib; {
+  meta = {
     homepage = "http://www.chiark.greenend.org.uk/~ian/adns/";
     description = "Asynchronous DNS Resolver Library";
-    license = licenses.lgpl2;
-
-    platforms = platforms.unix;
+    license = lib.licenses.lgpl2;
+    platforms = lib.platforms.unix;
   };
 })
