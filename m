From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] duktape: use upstream pkg-config file
Date: Wed, 23 Apr 2025 20:05:13 +0000
Message-ID: <401221.patch.8d6da7ef07fa@nixpkgs.nixlore.dev>
In-Reply-To: <401221@nixpkgs.nixlore.dev>
References: <401221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401221/commits/8d6da7ef07fa814002cce7d07935463b0122b24e
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/duktape/duktape.pc.in | 10 ----------
 pkgs/by-name/du/duktape/package.nix   |  6 +++---
 2 files changed, 3 insertions(+), 13 deletions(-)
 delete mode 100644 pkgs/by-name/du/duktape/duktape.pc.in

diff --git a/pkgs/by-name/du/duktape/duktape.pc.in b/pkgs/by-name/du/duktape/duktape.pc.in
deleted file mode 100644
index d34edb320e2e..000000000000
--- a/pkgs/by-name/du/duktape/duktape.pc.in
+++ /dev/null
@@ -1,10 +0,0 @@
-prefix=@out@
-exec_prefix=${prefix}
-libdir=${exec_prefix}/lib
-includedir=${prefix}/include
-
-Name: duktape
-Description: An embeddable Javascript engine, with a focus on portability and compact footprint
-Version: @version@
-Libs: -L${libdir} -lduktape
-Cflags: -I${includedir}
diff --git a/pkgs/by-name/du/duktape/package.nix b/pkgs/by-name/du/duktape/package.nix
index 9cb67506022b..c7443c99ce15 100644
--- a/pkgs/by-name/du/duktape/package.nix
+++ b/pkgs/by-name/du/duktape/package.nix
@@ -26,7 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
       make -f Makefile.cmdline
     ''
     + lib.optionalString (!stdenv.hostPlatform.isStatic) ''
-      make -f Makefile.sharedlibrary
+      make INSTALL_PREFIX="$out" -f Makefile.sharedlibrary
     '';
 
   installPhase =
@@ -37,8 +37,8 @@ stdenv.mkDerivation (finalAttrs: {
     + lib.optionalString (!stdenv.hostPlatform.isStatic) ''
       install -d $out/lib/pkgconfig
       install -d $out/include
-      make -f Makefile.sharedlibrary install INSTALL_PREFIX=$out
-      substituteAll ${./duktape.pc.in} $out/lib/pkgconfig/duktape.pc
+
+      make INSTALL_PREFIX="$out" -f Makefile.sharedlibrary install
     '';
 
   enableParallelBuilding = true;
