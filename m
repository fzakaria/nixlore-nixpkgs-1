From: "Leon" <leon.erd@student.uibk.ac.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ranger: make ueberzug default for image preview
Date: Wed, 03 Jul 2024 11:37:34 +0000
Message-ID: <324319.patch.35dc93558eee@nixpkgs.nixlore.dev>
In-Reply-To: <324319@nixpkgs.nixlore.dev>
References: <324319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324319/commits/35dc93558eeeb2db7482ee361d4361aa9dc3a40f
X-GitHub-Login: leon-erd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/file-managers/ranger/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/file-managers/ranger/default.nix b/pkgs/applications/file-managers/ranger/default.nix
index ee2df2a60f69..3c2c796a6189 100644
--- a/pkgs/applications/file-managers/ranger/default.nix
+++ b/pkgs/applications/file-managers/ranger/default.nix
@@ -1,4 +1,4 @@
-{ lib, fetchFromGitHub, python3Packages, file, less, highlight, w3m, ranger, imagemagick, testers
+{ lib, fetchFromGitHub, python3Packages, file, less, highlight, ueberzugpp, ranger, imagemagick, testers
 , imagePreviewSupport ? true
 , sixelPreviewSupport ? true
 , neoVimSupport ? true
@@ -23,7 +23,7 @@ python3Packages.buildPythonApplication rec {
   propagatedBuildInputs = [
     less
     file
-  ] ++ lib.optionals imagePreviewSupport [ python3Packages.pillow ]
+  ] ++ lib.optionals imagePreviewSupport [ python3Packages.pillow ueberzugpp ]
     ++ lib.optionals sixelPreviewSupport [ imagemagick ]
     ++ lib.optionals neoVimSupport [ python3Packages.pynvim ]
     ++ lib.optionals improvedEncodingDetection [ python3Packages.chardet ]
@@ -43,10 +43,9 @@ python3Packages.buildPythonApplication rec {
       --replace /usr/share $out/share \
       --replace "#set preview_script ~/.config/ranger/scope.sh" "set preview_script $out/share/doc/ranger/config/scope.sh"
   '' + lib.optionalString imagePreviewSupport ''
-    substituteInPlace ranger/ext/img_display.py \
-      --replace /usr/lib/w3m ${w3m}/libexec/w3m
+    substituteInPlace ranger/config/rc.conf \
+      --replace "set preview_images_method w3m" "set preview_images_method ueberzug"
 
-    # give image previews out of the box when building with w3m
     substituteInPlace ranger/config/rc.conf \
       --replace "set preview_images false" "set preview_images true"
   '';
