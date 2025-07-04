From: "Jon Hermansen" <jon@jh86.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] eiffelstudio: cleanup and address review comments
Date: Fri, 04 Jul 2025 23:35:28 +0000
Message-ID: <422556.patch.bcb6670f5c1c@nixpkgs.nixlore.dev>
In-Reply-To: <422556@nixpkgs.nixlore.dev>
References: <422556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422556/commits/bcb6670f5c1cee8891f0099aa645f9eb04db9b6c
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ei/eiffelstudio/build-debugging.patch     | 12 ---
 pkgs/by-name/ei/eiffelstudio/package.nix      | 85 ++++++++++---------
 2 files changed, 47 insertions(+), 50 deletions(-)
 delete mode 100644 pkgs/by-name/ei/eiffelstudio/build-debugging.patch

diff --git a/pkgs/by-name/ei/eiffelstudio/build-debugging.patch b/pkgs/by-name/ei/eiffelstudio/build-debugging.patch
deleted file mode 100644
index b408fc3a72b3..000000000000
--- a/pkgs/by-name/ei/eiffelstudio/build-debugging.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff -urpN PorterPackage.orig/compile_exes PorterPackage/compile_exes
---- PorterPackage.orig/compile_exes	2025-07-03 16:27:20.606469591 -0400
-+++ PorterPackage/compile_exes	2025-07-03 16:31:03.073989627 -0400
-@@ -72,7 +72,7 @@ cd $EXPORT_DIR
- fullrd C
- bunzip2 -c c.tar.bz2 | tar -xf -
- cd C
--. ./quick_configure >> $COMPILE_LOG 2>&1
-+. ./quick_configure 2>&1 | tee -a $COMPILE_LOG
- safe_md $EXPORT_DIR/runtimes
- cp run-time/*.so $EXPORT_DIR/runtimes
- cp run-time/*.a $EXPORT_DIR/runtimes
diff --git a/pkgs/by-name/ei/eiffelstudio/package.nix b/pkgs/by-name/ei/eiffelstudio/package.nix
index b8b94052a3f2..ccf74fb00143 100644
--- a/pkgs/by-name/ei/eiffelstudio/package.nix
+++ b/pkgs/by-name/ei/eiffelstudio/package.nix
@@ -1,12 +1,26 @@
 {
-  copyDesktopItems,
   fetchurl,
   lib,
   makeDesktopItem,
-  makeWrapper,
-  pkgs,
   stdenv,
 
+  # nativeBuildInputs
+  copyDesktopItems,
+  dotnet-sdk,
+  makeWrapper,
+  pax,
+  pkg-config,
+
+  # buildInputs
+  adwaita-icon-theme,
+  cairo,
+  dotnet-runtime,
+  gdk-pixbuf,
+  glib,
+  gtk3,
+  pango,
+  xorg,
+
   dotnetSupport ? false, # Untested integration with .NET, disabled for now
 }:
 
@@ -15,8 +29,8 @@ let
     {
       "x86_64-linux" = "linux-x86-64";
       "aarch64-linux" = "linux-arm64";
-      "x86_64-darwin" = "macosx-x86-64"; # Doesn't compile with clang yet
-      "aarch64-darwin" = "macosx-armv6"; # Need to do more testing on macOS
+      "x86_64-darwin" = "macosx-x86-64"; # Doesn't compile on macOS yet
+      "aarch64-darwin" = "macosx-armv6"; # Need to do more testing
     }
     .${stdenv.system} or null;
 in
@@ -29,48 +43,38 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-/XoewqCeh1NfB3ve9UL+0WZfZ5DEa4N7REl67Ftlxt0=";
   };
 
-  nativeBuildInputs =
-    with pkgs;
-    [
-      coreutils
-      copyDesktopItems
-      gnused
-      makeWrapper
-      pax
-      pkg-config
-    ]
-    ++ lib.optional dotnetSupport dotnet-sdk;
-
-  buildInputs =
-    with pkgs;
-    [
-      adwaita-icon-theme
-      cairo
-      gdk-pixbuf
-      glib
-      gtk3
-      pango
-      pkg-config
-      xorg.libX11
-      xorg.libXtst
-    ]
-    ++ lib.optional dotnetSupport dotnet-runtime;
+  nativeBuildInputs = [
+    copyDesktopItems
+    makeWrapper
+    pax
+    pkg-config
+  ] ++ lib.optional dotnetSupport dotnet-sdk;
+
+  buildInputs = [
+    adwaita-icon-theme
+    cairo
+    gdk-pixbuf
+    glib
+    gtk3
+    pango
+    xorg.libX11
+    xorg.libXtst
+  ] ++ lib.optional dotnetSupport dotnet-runtime;
 
   sourceRoot = "PorterPackage";
-  #patches = [ ./build-debugging.patch ]; # Leaving this here in case I need it later
   postPatch = ''
     # A script inside this tarball depends on hardcoded coreutils + gnused paths
     tar -xf c.tar.bz2
 
     # All of these (not shebang) references to /bin must be replaced
-    for i in cp ln mv rm; do
-      substituteInPlace C/CONFIGS/${platformName} --replace-fail "/bin/$i" "${pkgs.coreutils}/bin/$i"
+    for i in cp ln mv rm sed; do
+      substituteInPlace C/CONFIGS/${platformName} --replace-fail "/bin/$i" "$i"
     done
-    substituteInPlace C/CONFIGS/${platformName} --replace-fail "/bin/sed" "${pkgs.gnused}/bin/sed"
 
-    # Re-assemble the tarball with fixed up paths
+    # Re-assemble the tarball with fixed up paths and clean up after ourselves
     rm c.tar.bz2
     tar -cjSf c.tar.bz2 C
+    rm -rf C
   '';
 
   hardeningDisable = [ "format" ]; # Allow printf without a format string
@@ -89,8 +93,13 @@ stdenv.mkDerivation rec {
     cp -r Eiffel_${lib.versions.majorMinor version} $out/opt
     install -Dm444 packaging/logo.png $out/share/icons/estudio.png
 
-    makeWrapper $out/opt/Eiffel_${lib.versions.majorMinor version}/studio/spec/${platformName}/bin/ec $out/bin/ec --set ISE_EIFFEL $out/opt/Eiffel_${lib.versions.majorMinor version} --set ISE_PLATFORM ${platformName}
-    makeWrapper $out/opt/Eiffel_${lib.versions.majorMinor version}/studio/spec/${platformName}/bin/estudio $out/bin/estudio --set ISE_EIFFEL $out/opt/Eiffel_${lib.versions.majorMinor version} --set ISE_PLATFORM ${platformName}
+    ise_eiffel=$out/opt/Eiffel_${lib.versions.majorMinor version}
+    makeWrapper $ise_eiffel/studio/spec/${platformName}/bin/ec $out/bin/ec \
+      --set ISE_EIFFEL $ise_eiffel \
+      --set ISE_PLATFORM ${platformName}
+    makeWrapper $ise_eiffel/studio/spec/${platformName}/bin/estudio $out/bin/estudio \
+      --set ISE_EIFFEL $ise_eiffel \
+      --set ISE_PLATFORM ${platformName}
 
     runHook postInstall
   '';
