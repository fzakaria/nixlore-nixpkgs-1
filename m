From: "James Atkins" <james@jamesatkins.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] Fix installation from ISO
Date: Sun, 17 Nov 2024 23:12:08 +0000
Message-ID: <356831.patch.08cd37ca4bd8@nixpkgs.nixlore.dev>
In-Reply-To: <356831@nixpkgs.nixlore.dev>
References: <356831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356831/commits/08cd37ca4bd8c3d1a9d7b387447954fa674f01ba
X-GitHub-Login: james-atkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

!!! This is not tested as I do not have access to an ISO !!!

Unpack ISO contents to "source".
If installing from mpm downloaded files, link them to "source" too.
---
 pkgs/by-name/ma/matlab/package.nix | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ma/matlab/package.nix b/pkgs/by-name/ma/matlab/package.nix
index b531d160bdb2..4b9803a01f35 100644
--- a/pkgs/by-name/ma/matlab/package.nix
+++ b/pkgs/by-name/ma/matlab/package.nix
@@ -39,13 +39,22 @@ stdenvNoCC.mkDerivation (self: {
     let
       unpack =
         if self.src ? "matlab-download" then
-          # Downloaded using fetchFromMPM: already unpacked
-          { dontUnpack = true; }
+          # Downloaded using fetchFromMPM: already unpacked. The downloaded files are large so
+          # avoid the default unpack phase which copies everything to the current directory.
+          # Instead symlink them to source.
+          {
+            unpackPhase = ''
+              runHook preUnpack
+              ln -s $src source
+              runHook postUnpack
+            '';
+            sourceRoot = ".";
+          }
         else
-          # Assume this is an ISO image from requireFile: need to unpack
+          # Assume this is an ISO image from requireFile: unpack ISO contents to source.
           {
             nativeBuildInputs = [ libarchive ];
-            unpackCmd = "bsdtar -vxf $curSrc";
+            unpackCmd = "bsdtar -vxf $curSrc -C source";
             sourceRoot = ".";
           };
     in
@@ -63,7 +72,7 @@ stdenvNoCC.mkDerivation (self: {
         installPhase = ''
           # As mpm is bubblewrapped, it cannot write to $out directly
           # https://github.com/NixOS/nixpkgs/issues/239017
-          ${lib.getExe matlab-package-manager} install --source "$src" --destination matlab --products "''${products[@]}"
+          ${lib.getExe matlab-package-manager} install --source source --destination matlab --products "''${products[@]}"
           mv matlab $out
           ln -s /etc/matlab $out/licenses
         '';
