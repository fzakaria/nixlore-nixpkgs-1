From: "James Atkins" <james@jamesatkins.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] Refine unpack phase
Date: Sun, 17 Nov 2024 23:12:09 +0000
Message-ID: <356831.patch.c9742f6200d5@nixpkgs.nixlore.dev>
In-Reply-To: <356831@nixpkgs.nixlore.dev>
References: <356831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356831/commits/c9742f6200d52ad22fd17433264e3e5c7097cb61
X-GitHub-Login: james-atkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If src is the fetcher, use the standard unpack phase.
Else, try to unpack the ISO using bsdtar.
---
 pkgs/by-name/ma/matlab/package.nix | 31 +++++++++---------------------
 1 file changed, 9 insertions(+), 22 deletions(-)

diff --git a/pkgs/by-name/ma/matlab/package.nix b/pkgs/by-name/ma/matlab/package.nix
index 4b9803a01f35..900576ac3f4a 100644
--- a/pkgs/by-name/ma/matlab/package.nix
+++ b/pkgs/by-name/ma/matlab/package.nix
@@ -37,26 +37,11 @@ stdenvNoCC.mkDerivation (self: {
 
   unwrapped =
     let
-      unpack =
-        if self.src ? "matlab-download" then
-          # Downloaded using fetchFromMPM: already unpacked. The downloaded files are large so
-          # avoid the default unpack phase which copies everything to the current directory.
-          # Instead symlink them to source.
-          {
-            unpackPhase = ''
-              runHook preUnpack
-              ln -s $src source
-              runHook postUnpack
-            '';
-            sourceRoot = ".";
-          }
-        else
-          # Assume this is an ISO image from requireFile: unpack ISO contents to source.
-          {
-            nativeBuildInputs = [ libarchive ];
-            unpackCmd = "bsdtar -vxf $curSrc -C source";
-            sourceRoot = ".";
-          };
+      unpack = lib.optionalAttrs (!(self.src ? "matlab-download")) {
+        # Assume this is an ISO image from requireFile: unpack ISO contents
+        nativeBuildInputs = [ libarchive ];
+        unpackCmd = "bsdtar -vxf $curSrc -C iso";
+      };
     in
     stdenvNoCC.mkDerivation (
       {
@@ -65,6 +50,7 @@ stdenvNoCC.mkDerivation (self: {
 
         __structuredAttrs = true;
 
+        dontMakeSourcesWritable = true;
         dontConfigure = true;
         dontBuild = true;
         dontFixup = true;
@@ -72,8 +58,9 @@ stdenvNoCC.mkDerivation (self: {
         installPhase = ''
           # As mpm is bubblewrapped, it cannot write to $out directly
           # https://github.com/NixOS/nixpkgs/issues/239017
-          ${lib.getExe matlab-package-manager} install --source source --destination matlab --products "''${products[@]}"
-          mv matlab $out
+          dest="$(realpath ../install)"
+          ${lib.getExe matlab-package-manager} install --source "$(pwd)" --destination "$dest" --products "''${products[@]}"
+          mv $dest $out
           ln -s /etc/matlab $out/licenses
         '';
       }
