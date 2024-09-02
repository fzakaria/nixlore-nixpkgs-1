From: "Yuxuan Shui" <yshuiv7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fontconfig: include /etc/fonts/conf.d in system-wide config
Date: Mon, 02 Sep 2024 05:07:51 +0000
Message-ID: <338937.patch.1e0300185a99@nixpkgs.nixlore.dev>
In-Reply-To: <338937@nixpkgs.nixlore.dev>
References: <338937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338937/commits/1e0300185a99bf3e5988bec2caf6737e7d8a8aa8
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commit c55536c53c35746e38fc9ab6040993a795cea9db parameterized the
"include" directive in fonts.conf created by make-font-conf.xsl.
But it forgot to update the one use of make-font-conf.xsl in the
fontconfig derivation.

Fixes #324516 #338933
---
 nixos/modules/config/fonts/fontconfig.nix         | 8 +-------
 pkgs/development/libraries/fontconfig/default.nix | 1 +
 2 files changed, 2 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/config/fonts/fontconfig.nix b/nixos/modules/config/fonts/fontconfig.nix
index feb7546b8de8..7b58d3adc22b 100644
--- a/nixos/modules/config/fonts/fontconfig.nix
+++ b/nixos/modules/config/fonts/fontconfig.nix
@@ -177,14 +177,8 @@ let
     mkdir -p $dst
 
     # fonts.conf
-    cp ${pkg.out}/etc/fonts/fonts.conf \
+    ln -s ${pkg.out}/etc/fonts/fonts.conf \
           $dst/../fonts.conf
-
-    # horrible sed hack to add the line that was accidentally removed
-    # from the default config in #324516
-    # FIXME: fix that, revert this
-    sed '5i <include ignore_missing="yes">/etc/fonts/conf.d</include>' -i $dst/../fonts.conf
-
     # TODO: remove this legacy symlink once people stop using packages built before #95358 was merged
     mkdir -p $out/etc/fonts/2.11
     ln -s /etc/fonts/fonts.conf \
diff --git a/pkgs/development/libraries/fontconfig/default.nix b/pkgs/development/libraries/fontconfig/default.nix
index 569c2716f0e5..54a84e2fcaa8 100644
--- a/pkgs/development/libraries/fontconfig/default.nix
+++ b/pkgs/development/libraries/fontconfig/default.nix
@@ -70,6 +70,7 @@ stdenv.mkDerivation (finalAttrs: {
     cd "$out/etc/fonts"
     xsltproc --stringparam fontDirectories "${dejavu_fonts.minimal}" \
       --path $out/share/xml/fontconfig \
+      --stringparam includes "/etc/fonts/conf.d" \
       ${./make-fonts-conf.xsl} $out/etc/fonts/fonts.conf \
       > fonts.conf.tmp
     mv fonts.conf.tmp $out/etc/fonts/fonts.conf
