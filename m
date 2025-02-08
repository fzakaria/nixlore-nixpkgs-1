From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] duktape: fix static
Date: Sat, 08 Feb 2025 13:37:17 +0000
Message-ID: <380368.patch.91e2c22089fb@nixpkgs.nixlore.dev>
In-Reply-To: <380368@nixpkgs.nixlore.dev>
References: <380368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380368/commits/91e2c22089fb24b73e6b78bf17853cb5dc1dcf07
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream build system has no way to build a shared library, but
having the command line tool is better than nothing.
---
 pkgs/by-name/du/duktape/package.nix | 30 +++++++++++++++++------------
 1 file changed, 18 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/du/duktape/package.nix b/pkgs/by-name/du/duktape/package.nix
index c285f44a5e4a..9cb67506022b 100644
--- a/pkgs/by-name/du/duktape/package.nix
+++ b/pkgs/by-name/du/duktape/package.nix
@@ -21,19 +21,25 @@ stdenv.mkDerivation (finalAttrs: {
     validatePkgConfig
   ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ fixDarwinDylibNames ];
 
-  buildPhase = ''
-    make -f Makefile.sharedlibrary
-    make -f Makefile.cmdline
-  '';
+  buildPhase =
+    ''
+      make -f Makefile.cmdline
+    ''
+    + lib.optionalString (!stdenv.hostPlatform.isStatic) ''
+      make -f Makefile.sharedlibrary
+    '';
 
-  installPhase = ''
-    install -d $out/bin
-    install -m755 duk $out/bin/
-    install -d $out/lib/pkgconfig
-    install -d $out/include
-    make -f Makefile.sharedlibrary install INSTALL_PREFIX=$out
-    substituteAll ${./duktape.pc.in} $out/lib/pkgconfig/duktape.pc
-  '';
+  installPhase =
+    ''
+      install -d $out/bin
+      install -m755 duk $out/bin/
+    ''
+    + lib.optionalString (!stdenv.hostPlatform.isStatic) ''
+      install -d $out/lib/pkgconfig
+      install -d $out/include
+      make -f Makefile.sharedlibrary install INSTALL_PREFIX=$out
+      substituteAll ${./duktape.pc.in} $out/lib/pkgconfig/duktape.pc
+    '';
 
   enableParallelBuilding = true;
 
