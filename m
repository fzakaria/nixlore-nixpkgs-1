From: "Zitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] xorg.fontbh{100,75}dpi: consider Lucida Bitmap Font License as free
Date: Wed, 26 Jun 2024 00:28:17 +0000
Message-ID: <322521.patch.9418ed120399@nixpkgs.nixlore.dev>
In-Reply-To: <322521@nixpkgs.nixlore.dev>
References: <322521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322521/commits/9418ed12039956c16843a6feeb1229825585630a
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also fix some errors in overrides.nix
---
 lib/licenses.nix                    | 16 ++++++++++++++++
 pkgs/servers/x11/xorg/overrides.nix | 29 +++++++++++++----------------
 2 files changed, 29 insertions(+), 16 deletions(-)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 38bd8ef54d5e..f3565ce12077 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -867,6 +867,22 @@ in mkLicense lset) ({
     fullName = "Lucent Public License v1.02";
   };
 
+  lucidaBitmapFonts = {
+    spxId = "Lucida-Bitmap-Fonts";
+    fullName = "Lucida Bitmap Fonts License";
+    # We consider this as free which is debatable, however
+    # > use […] in individual and commercial software
+    # usage in software implies redistribution
+    # > Users are granted […] to use the trademark […] if the fonts […] are not modified […].
+    # inplies that modification is allowed
+    # Other Opinions:
+    # - SPDX Lists the license (meaning it is free according to their inclusion policy)
+    # - Fedora and other Linux Distributions allow this License:
+    # - https://docs.fedoraproject.org/en-US/legal/allowed-licenses/#_allowed_font_licenses (accessed 2024-06-27)
+    # - Wikipedia says the license is "commercial": https://en.wikipedia.org/w/index.php?title=Lucida&oldid=1182121399
+    free = true;
+  };
+
   miros = {
     spdxId = "MirOS";
     fullName = "MirOS License";
diff --git a/pkgs/servers/x11/xorg/overrides.nix b/pkgs/servers/x11/xorg/overrides.nix
index a52d258fc9ed..d4c127060e71 100644
--- a/pkgs/servers/x11/xorg/overrides.nix
+++ b/pkgs/servers/x11/xorg/overrides.nix
@@ -191,31 +191,28 @@ final: prev: {
     };
   });
 
-
-  # Lucida Bigelow & Holmes fonts
-  # the legal notice only allows the the use of the software
-  # there are no statements about it being redistributable
-  # changing is not allowed unless is is "absolutely necessary"
-  # the typewriter fonts only include a copyright
-  # Wikipedia says the license is "commercial":
-  # https://en.wikipedia.org/wiki/Lucida
   fontbh75dpi = prev.fontbh75dpi.overrideAttrs (attrs: {
     meta = attrs.meta // {
-      license = lib.licenses.unfree;
+      license = lib.licenses.lucidaBitmapFonts;
     };
   });
+
   fontbh100dpi = prev.fontbh100dpi.overrideAttrs (attrs: {
     meta = attrs.meta // {
-      license = lib.licenses.unfree;
+      license = lib.licenses.lucidaBitmapFonts;
     };
   });
+
   fontbhlucidatypewriter75dpi = prev.fontbhlucidatypewriter75dpi.overrideAttrs (attrs: {
     meta = attrs.meta // {
+      # only include a copyright
       license = lib.licenses.unfree;
     };
   });
+
   fontbhlucidatypewriter100dpi = prev.fontbhlucidatypewriter100dpi.overrideAttrs (attrs: {
     meta = attrs.meta // {
+      # only include a copyright
       license = lib.licenses.unfree;
     };
   });
@@ -446,8 +443,8 @@ final: prev: {
     };
   });
 
-  gccmakedep = prev.gccmakedep.overrideAttrs (prev: {
-    meta = prev // {
+  gccmakedep = prev.gccmakedep.overrideAttrs (attrs: {
+    meta = attrs.meta // {
       license = with lib.licenses; [
         # COPYING file suggests looking at the Copyright headers of every file:
         gpl2Plus
@@ -471,15 +468,15 @@ final: prev: {
     };
   });
 
-  iceauth = prev.iceauth.overrideAttrs (prev: {
-    meta = prev // {
+  iceauth = prev.iceauth.overrideAttrs (attrs: {
+    meta = attrs.meta // {
       license = lib.licenses.mitOpenGroup;
       mainProgram = "iceauth";
     };
   });
 
-  ico = prev.ico.overrideAttrs (prev: {
-    meta = prev // {
+  ico = prev.ico.overrideAttrs (attrs: {
+    meta = attrs.meta // {
       license = with lib.licenses; [
         x11
         smlnj
