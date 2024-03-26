From: "Matthieu Coudron" <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/development/libraries/fontconfig/make-fonts-conf.nix
Date: Tue, 26 Mar 2024 15:17:28 +0000
Message-ID: <299220.patch.3c2246e8feeb@nixpkgs.nixlore.dev>
In-Reply-To: <299220@nixpkgs.nixlore.dev>
References: <299220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299220/commits/3c2246e8feeb8bf4e35fce9a5249f050337e7687
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Vincenzo Mantova <1962985+xworld21@users.noreply.github.com>
---
 pkgs/development/libraries/fontconfig/make-fonts-conf.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/fontconfig/make-fonts-conf.nix b/pkgs/development/libraries/fontconfig/make-fonts-conf.nix
index 08efe44c73d7..a03f7446b0ab 100644
--- a/pkgs/development/libraries/fontconfig/make-fonts-conf.nix
+++ b/pkgs/development/libraries/fontconfig/make-fonts-conf.nix
@@ -1,9 +1,9 @@
 { runCommand, stdenv, lib, libxslt, fontconfig, dejavu_fonts }:
 
+let fontconfig_ = fontconfig; in
 {
+  fontconfig ? fontconfig_
   # an array of fonts, e.g. `[ pkgs.dejavu_fonts.minimal ]`
-
-  fontconfig ? fontconfig
 ,  fontDirectories
   , impureFontDirectories ? [
     # nix user profile
