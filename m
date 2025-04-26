From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xastir: fix cross, enable strictDeps, update meta, modernize
Date: Sat, 26 Apr 2025 11:33:10 +0000
Message-ID: <402004.patch.908314b36f5e@nixpkgs.nixlore.dev>
In-Reply-To: <402004@nixpkgs.nixlore.dev>
References: <402004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402004/commits/908314b36f5ea8ca14c1e2bb7acfa713ec4ee6bd
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xa/xastir/package.nix | 48 +++++++++++++++++++++++++-----
 1 file changed, 40 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/xa/xastir/package.nix b/pkgs/by-name/xa/xastir/package.nix
index 8c3c452a3b29..a9050f519a85 100644
--- a/pkgs/by-name/xa/xastir/package.nix
+++ b/pkgs/by-name/xa/xastir/package.nix
@@ -4,9 +4,12 @@
   fetchFromGitHub,
   autoreconfHook,
   pkg-config,
+  bashNonInteractive,
   curl,
   db,
+  gnused,
   libgeotiff,
+  libtiff,
   xorg,
   motif,
   pcre2,
@@ -24,19 +27,22 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "xastir";
     repo = "xastir";
-    rev = "Release-${version}";
+    tag = "Release-${version}";
     hash = "sha256-EQXSfH4b5vMiprFcMXCUDNl+R1cHSj9CyhZnUPAMoCw=";
   };
 
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
+    perl
   ];
 
   buildInputs = [
+    bashNonInteractive
     curl
     db
     libgeotiff
+    libtiff
     xorg.libXpm
     xorg.libXt
     motif
@@ -48,15 +54,41 @@ stdenv.mkDerivation rec {
     libax25
   ];
 
-  configureFlags = [ "--with-motif-includes=${motif}/include" ];
+  strictDeps = true;
+
+  configureFlags = [
+    "--with-motif-includes=${lib.getDev motif}/include"
+    "ac_cv_path_gm=${lib.getExe' graphicsmagick "gm"}"
+    "ac_cv_path_convert=${lib.getExe' graphicsmagick "convert"}"
+    "ac_cv_header_xtiffio_h=yes"
+    "ac_cv_path_GMAGIC_BIN=${lib.getExe' (lib.getDev graphicsmagick) "GraphicsMagick-config"}"
+  ];
+
+  makeFlags = [
+    "AR=${stdenv.cc.targetPrefix}ar"
+  ];
+
+  postPatch = ''
+    patchShebangs --build scripts/lang*.pl
+
+    # checks for files in /usr/bin/
+    substituteInPlace acinclude.m4 \
+      --replace-fail "AC_CHECK_FILE" "# AC_CHECK_FILE"
+    # would pick up builder sed from $PATH
+    substituteInPlace configure.ac \
+      --replace-fail 'AC_DEFINE_UNQUOTED(SED_PATH, "''${sed}", [Path to sed])' \
+                     'AC_DEFINE_UNQUOTED(SED_PATH, "${lib.getExe gnused}", [Path to sed])'
+  '';
 
-  postPatch = "patchShebangs .";
+  preInstall = ''
+    patchShebangs --host --update .
+  '';
 
-  meta = with lib; {
+  meta = {
     description = "Graphical APRS client";
-    homepage = "https://xastir.org";
-    license = licenses.gpl2;
-    maintainers = [ maintainers.ehmry ];
-    platforms = platforms.linux;
+    homepage = "https://github.com/xastir/xastir";
+    license = lib.licenses.gpl2Plus;
+    maintainers = [ lib.maintainers.ehmry ];
+    platforms = lib.platforms.linux;
   };
 }
