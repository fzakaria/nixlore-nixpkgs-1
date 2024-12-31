From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] xfce.exo: Move perl to nativeBuildInputs
Date: Tue, 31 Dec 2024 14:50:02 +0000
Message-ID: <369692.patch.258d7b7f8b3b@nixpkgs.nixlore.dev>
In-Reply-To: <369692@nixpkgs.nixlore.dev>
References: <369692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369692/commits/258d7b7f8b3b532bd2dd7adf9d4e0033659b83e7
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* exo-compose-mail has been removed (both here and xfce4-settings).
* Xfce is actively getting rid of intltool and to get ready for it,
  make-exo-alias.pl requires perl.
---
 pkgs/desktops/xfce/core/exo/default.nix | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/desktops/xfce/core/exo/default.nix b/pkgs/desktops/xfce/core/exo/default.nix
index 8567100f076b..935d7fd23cf3 100644
--- a/pkgs/desktops/xfce/core/exo/default.nix
+++ b/pkgs/desktops/xfce/core/exo/default.nix
@@ -1,5 +1,14 @@
-{ lib, mkXfceDerivation, docbook_xsl, glib, libxslt, gtk3
-, libxfce4ui, libxfce4util, perl }:
+{
+  lib,
+  mkXfceDerivation,
+  docbook_xsl,
+  glib,
+  libxslt,
+  gtk3,
+  libxfce4ui,
+  libxfce4util,
+  perl,
+}:
 
 mkXfceDerivation {
   category = "xfce";
@@ -11,6 +20,7 @@ mkXfceDerivation {
   nativeBuildInputs = [
     libxslt
     docbook_xsl
+    perl
   ];
 
   buildInputs = [
@@ -18,7 +28,6 @@ mkXfceDerivation {
     glib
     libxfce4ui
     libxfce4util
-    (perl.withPackages(ps: with ps; [ URI ])) # for $out/lib/xfce4/exo/exo-compose-mail
   ];
 
   meta = with lib; {
