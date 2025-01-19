From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyp2mat: fix cross build
Date: Sun, 19 Jan 2025 10:52:44 +0000
Message-ID: <375019.patch.290030cafc4c@nixpkgs.nixlore.dev>
In-Reply-To: <375019@nixpkgs.nixlore.dev>
References: <375019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375019/commits/290030cafc4c31e48d3997bcae8c44896277ab44
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyp2mat/package.nix | 22 +++++++++++++++++-----
 1 file changed, 17 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/hy/hyp2mat/package.nix b/pkgs/by-name/hy/hyp2mat/package.nix
index a09766c38a1d..5e92f8b4eee6 100644
--- a/pkgs/by-name/hy/hyp2mat/package.nix
+++ b/pkgs/by-name/hy/hyp2mat/package.nix
@@ -12,6 +12,7 @@
   pkg-config,
   libpng,
   zlib,
+  buildPackages,
 }:
 
 stdenv.mkDerivation rec {
@@ -25,8 +26,24 @@ stdenv.mkDerivation rec {
     sha256 = "03ibk51swxfl7pfrhcrfiffdi4mnf8kla0g1xj1lsrvrjwapfx03";
   };
 
+  postPatch = ''
+    substituteInPlace doc/Makefile.am --replace-fail \
+      '$(HELP2MAN) --output=$@ --no-info --include=$< $(PROGNAME)' \
+      '$(HELP2MAN) --output=$@ --no-info --include=$< ${
+        if stdenv.buildPlatform.canExecute stdenv.hostPlatform then
+          (placeholder "out")
+        else
+          buildPackages.hyp2mat
+      }/bin/`basename $(PROGNAME)`'
+  '';
+
   nativeBuildInputs = [
     autoreconfHook
+    bison
+    flex
+    gengetopt
+    groff
+    help2man
     pkg-config
   ];
 
@@ -34,11 +51,6 @@ stdenv.mkDerivation rec {
     libharu
     libpng
     zlib
-    bison
-    flex
-    gengetopt
-    help2man
-    groff
   ];
 
   configureFlags = [ "--enable-library" ];
