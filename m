From: "Bu Kun" <65808665+pokon548@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wpsoffice{-cn}: fix bold font rendering glitch
Date: Mon, 26 Feb 2024 02:09:48 +0000
Message-ID: <291466.patch.727a003d1709@nixpkgs.nixlore.dev>
In-Reply-To: <291466@nixpkgs.nixlore.dev>
References: <291466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291466/commits/727a003d170925c2d96a2762d967b39baf863a37
X-GitHub-Login: pokon548
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../wpsoffice/0000-WPS-compatiblity.patch     | 42 +++++++++++++++++++
 .../0001-Enable-long-PCF-family-names.patch   | 22 ++++++++++
 .../applications/office/wpsoffice/default.nix |  9 ++++
 3 files changed, 73 insertions(+)
 create mode 100644 pkgs/applications/office/wpsoffice/0000-WPS-compatiblity.patch
 create mode 100644 pkgs/applications/office/wpsoffice/0001-Enable-long-PCF-family-names.patch

diff --git a/pkgs/applications/office/wpsoffice/0000-WPS-compatiblity.patch b/pkgs/applications/office/wpsoffice/0000-WPS-compatiblity.patch
new file mode 100644
index 000000000000..c74a0c1ddd47
--- /dev/null
+++ b/pkgs/applications/office/wpsoffice/0000-WPS-compatiblity.patch
@@ -0,0 +1,42 @@
+From 4ad8eb493b63d9e81378b073cbc6f1440aa21fbb Mon Sep 17 00:00:00 2001
+From: Fushan Wen <qydwhotmail@gmail.com>
+Date: Sun, 17 Sep 2023 13:15:29 +0800
+Subject: [PATCH] src/base/ftsynth.c: keep compatiblity in
+ FT_GlyphSlot_Embolden
+
+The delta is highly a matter of taste, but the style should be consistent. In some old applications x_scale and y_scale do not always match x_ppem and y_ppem, so fixed delta values will break bold fonts in those existing applications.
+---
+ src/base/ftsynth.c | 17 ++++++++++++++++-
+ 1 file changed, 16 insertions(+), 1 deletion(-)
+
+diff --git a/src/base/ftsynth.c b/src/base/ftsynth.c
+index f32edd338..c397a374f 100644
+--- a/src/base/ftsynth.c
++++ b/src/base/ftsynth.c
+@@ -98,7 +98,22 @@
+   FT_EXPORT_DEF( void )
+   FT_GlyphSlot_Embolden( FT_GlyphSlot  slot )
+   {
+-    FT_GlyphSlot_AdjustWeight( slot, 0x0AAA, 0x0AAA );
++    FT_UShort        units_per_EM;
++    FT_Size_Metrics* metrics;
++    FT_Fixed         xdelta, ydelta;
++
++    if ( !slot )
++      return;
++
++    units_per_EM = slot->face->units_per_EM;
++    metrics      = &( slot->face->size->metrics );
++
++    xdelta = FT_MulFix( units_per_EM, metrics->x_scale / 24 ) * 1024 /
++             (FT_Pos)metrics->x_ppem;
++    ydelta = FT_MulFix( units_per_EM, metrics->y_scale / 24 ) * 1024 /
++             (FT_Pos)metrics->y_ppem;
++
++    FT_GlyphSlot_AdjustWeight( slot, xdelta, ydelta );
+   }
+ 
+ 
+-- 
+GitLab
+
diff --git a/pkgs/applications/office/wpsoffice/0001-Enable-long-PCF-family-names.patch b/pkgs/applications/office/wpsoffice/0001-Enable-long-PCF-family-names.patch
new file mode 100644
index 000000000000..e38679e4184d
--- /dev/null
+++ b/pkgs/applications/office/wpsoffice/0001-Enable-long-PCF-family-names.patch
@@ -0,0 +1,22 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: "Jan Alexander Steffens (heftig)" <jan.steffens@gmail.com>
+Date: Sun, 14 May 2017 18:09:31 +0200
+Subject: [PATCH] Enable long PCF family names
+
+---
+ include/freetype/config/ftoption.h | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/include/freetype/config/ftoption.h b/include/freetype/config/ftoption.h
+index b3425e55feec..ecff3ccd12d6 100644
+--- a/include/freetype/config/ftoption.h
++++ b/include/freetype/config/ftoption.h
+@@ -887,7 +887,7 @@ FT_BEGIN_HEADER
+    * If this option is activated, it can be controlled with the
+    * `no-long-family-names` property of the 'pcf' driver module.
+    */
+-/* #define PCF_CONFIG_OPTION_LONG_FAMILY_NAMES */
++#define PCF_CONFIG_OPTION_LONG_FAMILY_NAMES
+ 
+ 
+   /*************************************************************************/
diff --git a/pkgs/applications/office/wpsoffice/default.nix b/pkgs/applications/office/wpsoffice/default.nix
index 78b559b8ff3f..2194369b513c 100644
--- a/pkgs/applications/office/wpsoffice/default.nix
+++ b/pkgs/applications/office/wpsoffice/default.nix
@@ -20,6 +20,7 @@
 , curl
 , coreutils
 , cacert
+, freetype
 , useChineseVersion ? false
 }:
 let
@@ -114,6 +115,14 @@ stdenv.mkDerivation rec {
       substituteInPlace $i \
         --replace /usr/bin $out/bin
     done
+
+    rm -f $out/opt/kingsoft/wps-office/office6/libfreetype.so.6
+    ln -sf ${freetype.overrideAttrs (e: rec {
+      patches = e.patches ++ [
+        ./0000-WPS-compatiblity.patch
+        ./0001-Enable-long-PCF-family-names.patch
+       ];
+    })}/lib/libfreetype.so.6 $out/opt/kingsoft/wps-office/office6
     runHook postInstall
   '';
 
