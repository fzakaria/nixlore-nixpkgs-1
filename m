From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] bup: fix strictDeps build, mark cross as broken
Date: Sun, 12 Jan 2025 14:32:28 +0000
Message-ID: <373202.patch.6deb37cf75df@nixpkgs.nixlore.dev>
In-Reply-To: <373202@nixpkgs.nixlore.dev>
References: <373202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373202/commits/6deb37cf75dffb0a2730656343fc2d2f4252fb15
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/bup/package.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bu/bup/package.nix b/pkgs/by-name/bu/bup/package.nix
index 24f595330460..3a9fb719bdcd 100644
--- a/pkgs/by-name/bu/bup/package.nix
+++ b/pkgs/by-name/bu/bup/package.nix
@@ -42,7 +42,6 @@ stdenv.mkDerivation {
   };
 
   buildInputs = [
-    git
     python3
   ];
   nativeBuildInputs = [
@@ -51,7 +50,13 @@ stdenv.mkDerivation {
     makeWrapper
   ];
 
-  postPatch = "patchShebangs .";
+  configurePlatforms = [ ];
+
+  postPatch = ''
+    patchShebangs --build .
+    substituteInPlace ./config/configure \
+      --replace-fail 'bup_git=' 'bup_git="${lib.getExe git}" #'
+  '';
 
   dontAddPrefix = true;
 
@@ -62,6 +67,7 @@ stdenv.mkDerivation {
     "LIBDIR=$(out)/lib/bup"
   ];
 
+  env.BUP_PYTHON_CONFIG = lib.getExe' (lib.getDev python3) "python-config";
   env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-Wno-error=implicit-function-declaration -Wno-error=implicit-int";
 
   postInstall = ''
@@ -88,5 +94,7 @@ stdenv.mkDerivation {
 
     platforms = platforms.linux ++ platforms.darwin;
     maintainers = with maintainers; [ rnhmjoj ];
+    # bespoke ./configure does not like cross
+    broken = stdenv.buildPlatform != stdenv.hostPlatform;
   };
 }
