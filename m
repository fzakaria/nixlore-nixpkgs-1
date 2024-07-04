From: "Matthieu C." <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] makeFontsConf: accept 'includes'
Date: Thu, 04 Jul 2024 09:20:42 +0000
Message-ID: <324516.patch.755e0c466065@nixpkgs.nixlore.dev>
In-Reply-To: <324516@nixpkgs.nixlore.dev>
References: <324516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324516/commits/755e0c4660656d260ab5b33ccda2e0ee89213e94
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lets you add pure font configuration without having to copy/paste the
whole generated config.
---
 pkgs/development/libraries/fontconfig/make-fonts-conf.nix | 8 ++++++--
 pkgs/development/libraries/fontconfig/make-fonts-conf.xsl | 7 +++++--
 2 files changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/fontconfig/make-fonts-conf.nix b/pkgs/development/libraries/fontconfig/make-fonts-conf.nix
index a03f7446b0ab..ff0d95ba4451 100644
--- a/pkgs/development/libraries/fontconfig/make-fonts-conf.nix
+++ b/pkgs/development/libraries/fontconfig/make-fonts-conf.nix
@@ -4,7 +4,7 @@ let fontconfig_ = fontconfig; in
 {
   fontconfig ? fontconfig_
   # an array of fonts, e.g. `[ pkgs.dejavu_fonts.minimal ]`
-,  fontDirectories
+  ,  fontDirectories
   , impureFontDirectories ? [
     # nix user profile
     "~/.nix-profile/lib/X11/fonts" "~/.nix-profile/share/fonts"
@@ -18,19 +18,23 @@ let fontconfig_ = fontconfig; in
   ++ lib.optionals stdenv.isDarwin [ "/Library/Fonts" "/System/Library/Fonts" ]
   # nix default profile
   ++ [ "/nix/var/nix/profiles/default/lib/X11/fonts" "/nix/var/nix/profiles/default/share/fonts" ]
+
+  # to include custom config
+  , includes ? ["/etc/fonts/conf.d"]
 }:
 
 runCommand "fonts.conf"
   {
     nativeBuildInputs = [ libxslt ];
     buildInputs = [ fontconfig ];
-    inherit fontDirectories;
+    inherit fontDirectories includes;
     # Add a default font for non-nixos systems, <1MB and in nixos defaults.
     impureFontDirectories = impureFontDirectories ++ [ dejavu_fonts.minimal ];
   }
   ''
     xsltproc --stringparam fontDirectories "$fontDirectories" \
       --stringparam impureFontDirectories "$impureFontDirectories" \
+      --stringparam includes "$includes" \
       --path ${fontconfig.out}/share/xml/fontconfig \
       ${./make-fonts-conf.xsl} ${fontconfig.out}/etc/fonts/fonts.conf \
       > $out
diff --git a/pkgs/development/libraries/fontconfig/make-fonts-conf.xsl b/pkgs/development/libraries/fontconfig/make-fonts-conf.xsl
index d04e4ffab967..aafa9345c87c 100644
--- a/pkgs/development/libraries/fontconfig/make-fonts-conf.xsl
+++ b/pkgs/development/libraries/fontconfig/make-fonts-conf.xsl
@@ -16,6 +16,7 @@
 
   <xsl:param name="fontDirectories" />
   <xsl:param name="impureFontDirectories" />
+  <xsl:param name="includes" />
 
   <xsl:template match="/fontconfig">
 
@@ -30,8 +31,10 @@
       <xsl:text>&#0010;</xsl:text>
 
       <!-- system-wide config -->
-      <include ignore_missing="yes">/etc/fonts/conf.d</include>
-      <xsl:text>&#0010;</xsl:text>
+      <xsl:for-each select="str:tokenize($includes)">
+        <include ignore_missing="yes"><xsl:value-of select="." /></include>
+        <xsl:text>&#0010;</xsl:text>
+      </xsl:for-each>
 
       <dir prefix="xdg">fonts</dir>
       <xsl:text>&#0010;</xsl:text>
