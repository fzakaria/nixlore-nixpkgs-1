From: "Fabian" <sehrtolleemailadresse@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] whitesur-gtk-theme: refactor
Date: Sun, 11 Aug 2024 08:17:24 +0000
Message-ID: <333875.patch.e663c52691b9@nixpkgs.nixlore.dev>
In-Reply-To: <333875@nixpkgs.nixlore.dev>
References: <333875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333875/commits/e663c52691b9d534a9ceb56b9724f175f0742997
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change was made due to the missing option "--monterey" and since libadwaita applications (e.g. GNOME's Nautilus) were not adapting their appearance to this theme.
Using the "--libadwaita" option was not possible before because - on the one hand - it was not one of the function's parameters and - on the other hand - the install script can - of course - not access the user's home directory.
---
 pkgs/data/themes/whitesur/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/data/themes/whitesur/default.nix b/pkgs/data/themes/whitesur/default.nix
index 969641b487dc..ea3f866c5e20 100644
--- a/pkgs/data/themes/whitesur/default.nix
+++ b/pkgs/data/themes/whitesur/default.nix
@@ -21,6 +21,7 @@
 , roundedMaxWindow ? false # default: false
 , nordColor ? false # default = false
 , darkerColor ? false # default = false
+, montereyStyle ? false # default = false
 }:
 
 let
@@ -72,6 +73,9 @@ stdenv.mkDerivation rec {
 
     # Provides a dummy home directory
     substituteInPlace shell/lib-core.sh --replace 'MY_HOME=$(getent passwd "''${MY_USERNAME}" | cut -d: -f6)' 'MY_HOME=/tmp'
+
+    # Place libadwaita files in a directory to be able to link them to ~/.config/gtk-4.0 correctly
+    substituteInPlace shell/lib-install.sh --replace "\''${HOME}/.config/gtk-4.0" "$out/gtk4"
   '';
 
   dontBuild = true;
@@ -82,6 +86,7 @@ stdenv.mkDerivation rec {
     mkdir -p $out/share/themes
 
     ./install.sh  \
+      --libadwaita \
       ${toString (map (x: "--alt " + x) altVariants)} \
       ${toString (map (x: "--color " + x) colorVariants)} \
       ${toString (map (x: "--opacity " + x) opacityVariants)} \
@@ -94,6 +99,7 @@ stdenv.mkDerivation rec {
       ${lib.optionalString (roundedMaxWindow == true) "--roundedmaxwindow"} \
       ${lib.optionalString (nordColor == true) "--nordcolor"} \
       ${lib.optionalString (darkerColor == true) "--darkercolor"} \
+      ${lib.optionalString (montereyStyle == true) "--monterey"} \
       --dest $out/share/themes
 
     jdupes --quiet --link-soft --recurse $out/share
