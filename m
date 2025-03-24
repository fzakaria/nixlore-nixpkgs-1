From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] asymptote: 2.95 -> 3.01
Date: Mon, 24 Mar 2025 21:58:06 +0000
Message-ID: <392887.patch.c97a591de443@nixpkgs.nixlore.dev>
In-Reply-To: <392887@nixpkgs.nixlore.dev>
References: <392887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392887/commits/c97a591de443b02deb4b61404b982e551a75cb12
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/asymptote/default.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/tools/graphics/asymptote/default.nix b/pkgs/tools/graphics/asymptote/default.nix
index 5caee29bf15d..a5574cf8303d 100644
--- a/pkgs/tools/graphics/asymptote/default.nix
+++ b/pkgs/tools/graphics/asymptote/default.nix
@@ -36,7 +36,7 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "2.95";
+  version = "3.01";
   pname = "asymptote";
 
   outputs = [
@@ -49,15 +49,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://sourceforge/asymptote/${finalAttrs.version}/asymptote-${finalAttrs.version}.src.tgz";
-    hash = "sha256-FWBP0Cy23bxbgHUp0ub8YXyCWhhN0Ne3E5DFZ66seOc=";
+    hash = "sha256-egUACsP2vwYx2uvSCZ8H/jLU9f17Siz8gFWwCNSXsIQ=";
   };
 
-  # https://github.com/vectorgraphics/asymptote/issues/513
-  postConfigure = lib.optionalString (stdenv.hostPlatform.isLinux) ''
-    substituteInPlace Makefile \
-      --replace-fail 'glew.o -lGLX' 'glew.o'
-  '';
-
   # override with TeX Live containers to avoid building sty, docs from source
   texContainer = null;
   texdocContainer = null;
