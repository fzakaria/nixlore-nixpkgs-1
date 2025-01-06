From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] wxGTK31, wxGTK32: drop setfile stub
Date: Mon, 06 Jan 2025 13:13:41 +0000
Message-ID: <371435.patch.ab07c0025d96@nixpkgs.nixlore.dev>
In-Reply-To: <371435@nixpkgs.nixlore.dev>
References: <371435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371435/commits/ab07c0025d965b042fed751eead70ae18bcd0761
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wx/wxGTK31/package.nix | 26 ++++++++------------------
 pkgs/by-name/wx/wxGTK32/package.nix | 17 ++++-------------
 pkgs/top-level/all-packages.nix     |  8 --------
 3 files changed, 12 insertions(+), 39 deletions(-)

diff --git a/pkgs/by-name/wx/wxGTK31/package.nix b/pkgs/by-name/wx/wxGTK31/package.nix
index 0f0595783c3d..5b40cd47a5c9 100644
--- a/pkgs/by-name/wx/wxGTK31/package.nix
+++ b/pkgs/by-name/wx/wxGTK31/package.nix
@@ -22,7 +22,6 @@
   withMesa ? !stdenv.hostPlatform.isDarwin,
   withWebKit ? stdenv.hostPlatform.isDarwin,
   webkitgtk_4_0,
-  setfile,
   libpng,
 }:
 
@@ -62,7 +61,6 @@ stdenv.mkDerivation rec {
     ++ lib.optional withMesa libGLU
     ++ lib.optional (withWebKit && !stdenv.hostPlatform.isDarwin) webkitgtk_4_0
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      setfile
       libpng
     ];
 
@@ -93,22 +91,14 @@ stdenv.mkDerivation rec {
     !stdenv.hostPlatform.isDarwin
   ) "${libGLU.out}/lib ${libGL.out}/lib ";
 
-  preConfigure =
-    ''
-      substituteInPlace configure --replace \
-        'SEARCH_INCLUDE=' 'DUMMY_SEARCH_INCLUDE='
-      substituteInPlace configure --replace \
-        'SEARCH_LIB=' 'DUMMY_SEARCH_LIB='
-      substituteInPlace configure --replace \
-        /usr /no-such-path
-    ''
-    + lib.optionalString stdenv.hostPlatform.isDarwin ''
-      substituteInPlace configure --replace \
-        'ac_cv_prog_SETFILE="/Developer/Tools/SetFile"' \
-        'ac_cv_prog_SETFILE="${setfile}/bin/SetFile"'
-      substituteInPlace configure --replace \
-        "-framework System" "-lSystem"
-    '';
+  preConfigure = ''
+    substituteInPlace configure --replace \
+      'SEARCH_INCLUDE=' 'DUMMY_SEARCH_INCLUDE='
+    substituteInPlace configure --replace \
+      'SEARCH_LIB=' 'DUMMY_SEARCH_LIB='
+    substituteInPlace configure --replace \
+      /usr /no-such-path
+  '';
 
   postInstall = "
     pushd $out/include
diff --git a/pkgs/by-name/wx/wxGTK32/package.nix b/pkgs/by-name/wx/wxGTK32/package.nix
index 0ceca1866cc4..a1e2ca6b7a5d 100644
--- a/pkgs/by-name/wx/wxGTK32/package.nix
+++ b/pkgs/by-name/wx/wxGTK32/package.nix
@@ -25,7 +25,6 @@
   withMesa ? !stdenv.hostPlatform.isDarwin,
   withWebKit ? true,
   webkitgtk_4_0,
-  setfile,
 }:
 let
   catch = fetchFromGitHub {
@@ -78,7 +77,6 @@ stdenv.mkDerivation rec {
     ++ lib.optional (withWebKit && stdenv.hostPlatform.isLinux) webkitgtk_4_0
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       expat
-      setfile
     ];
 
   configureFlags =
@@ -113,17 +111,10 @@ stdenv.mkDerivation rec {
     !stdenv.hostPlatform.isDarwin
   ) "${libGLU.out}/lib ${libGL.out}/lib";
 
-  preConfigure =
-    ''
-      cp -r ${catch}/* 3rdparty/catch/
-      cp -r ${nanosvg}/* 3rdparty/nanosvg/
-    ''
-    + lib.optionalString stdenv.hostPlatform.isDarwin ''
-      substituteInPlace configure \
-        --replace 'ac_cv_prog_SETFILE="/Developer/Tools/SetFile"' 'ac_cv_prog_SETFILE="${setfile}/bin/SetFile"'
-      substituteInPlace configure \
-        --replace "-framework System" "-lSystem"
-    '';
+  preConfigure = ''
+    cp -r ${catch}/* 3rdparty/catch/
+    cp -r ${nanosvg}/* 3rdparty/nanosvg/
+  '';
 
   postInstall = "
     pushd $out/include
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 59afa019e31c..e92581c71cee 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10916,14 +10916,6 @@ with pkgs;
   inherit (libsForQt5.callPackage ../development/libraries/wt { })
     wt4;
 
-  wxGTK31 = callPackage ../by-name/wx/wxGTK31/package.nix {
-    inherit (darwin.stubs) setfile;
-  };
-
-  wxGTK32 = callPackage ../by-name/wx/wxGTK32/package.nix {
-    inherit (darwin.stubs) setfile;
-  };
-
   wxSVG = callPackage ../development/libraries/wxSVG {
     wxGTK = wxGTK32;
   };
