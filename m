From: "Alexander V. Nikolaev" <avn@avnik.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] brltty: fix cross-compilation issues
Date: Tue, 08 Jul 2025 17:43:40 +0000
Message-ID: <423545.patch.f085ad6d3a74@nixpkgs.nixlore.dev>
In-Reply-To: <423545@nixpkgs.nixlore.dev>
References: <423545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423545/commits/f085ad6d3a74cadae4f241ce0824192665a633a0
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix various cross-compilation issues
minor changes on native build as well
(--replace -> --replace-fail, no-more-exists substitute cleanup, remove ldconfig call completely)

Signed-off-by: Alexander V. Nikolaev <avn@avnik.info>
---
 pkgs/by-name/br/brltty/package.nix | 38 +++++++++++++++++++++---------
 1 file changed, 27 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/br/brltty/package.nix b/pkgs/by-name/br/brltty/package.nix
index 7e4dca73324d..491cd8903e9a 100644
--- a/pkgs/by-name/br/brltty/package.nix
+++ b/pkgs/by-name/br/brltty/package.nix
@@ -17,6 +17,7 @@
   systemd,
   ncurses,
   udevCheckHook,
+  buildPackages,
 }:
 
 stdenv.mkDerivation rec {
@@ -32,13 +33,14 @@ stdenv.mkDerivation rec {
     pkg-config
     python3.pkgs.cython
     python3.pkgs.setuptools
-    tcl
+    tcl # One of build scripts require tclsh
     udevCheckHook
   ];
   buildInputs =
     [
       bluez
       ncurses.dev
+      tcl # For TCL bindings
     ]
     ++ lib.optional alsaSupport alsa-lib
     ++ lib.optional systemdSupport systemd;
@@ -82,18 +84,32 @@ stdenv.mkDerivation rec {
     "install-polkit"
   ];
 
-  preConfigure = ''
-    substituteInPlace configure --replace /sbin/ldconfig ldconfig
+  env = lib.optionalAttrs (stdenv.hostPlatform != stdenv.buildPlatform) {
+    # Build platform compilers for mk4build and second pass of ./configure
+    CC_FOR_BUILD = "${buildPackages.stdenv.cc}/bin/${buildPackages.stdenv.cc.targetPrefix}cc";
+  };
 
-    # Some script needs a working tclsh shebang
-    patchShebangs .
+  preConfigure =
+    ''
+      substituteInPlace configure --replace-fail "/sbin/ldconfig -n" "true"
 
-    # Skip impure operations
-    substituteInPlace Programs/Makefile.in    \
-      --replace install-writable-directory "" \
-      --replace install-apisoc-directory ""   \
-      --replace install-api-key ""
-  '';
+      # Some script needs a working tclsh shebang
+      patchShebangs .
+
+      # Skip impure operations
+      substituteInPlace Programs/Makefile.in    \
+        --replace-fail install-apisoc-directory ""   \
+        --replace-fail install-api-key ""
+    ''
+    + lib.optionalString (stdenv.hostPlatform != stdenv.buildPlatform) ''
+      # ./configure call itself second time for build platform, if it fail -- it fails silently, make it visible
+      # (this is not mandatory changing, but make further maintaining easier)
+      substituteInPlace mk4build \
+        --replace-fail "--quiet" ""
+      # Respect targetPrefix when invoking ar
+      substituteInPlace Programs/Makefile.in \
+        --replace-fail "ar " "$AR "
+    '';
 
   postInstall = ''
     # Rewrite absolute paths
