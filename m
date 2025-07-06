From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Revert "po4a: disable tests"
Date: Sun, 06 Jul 2025 11:14:38 +0000
Message-ID: <422913.patch.193cad7ea69b@nixpkgs.nixlore.dev>
In-Reply-To: <422913@nixpkgs.nixlore.dev>
References: <422913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422913/commits/193cad7ea69bca6c648ece9b6f887bf662df6a15
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 0be5477be0b7345b58bcfde31f1aa7664ce18d5b.

Fix is now applied.
---
 pkgs/development/perl-modules/Po4a/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/perl-modules/Po4a/default.nix b/pkgs/development/perl-modules/Po4a/default.nix
index 19dca9e70b46..9974cc217752 100644
--- a/pkgs/development/perl-modules/Po4a/default.nix
+++ b/pkgs/development/perl-modules/Po4a/default.nix
@@ -105,9 +105,7 @@ buildPerlPackage rec {
   # https://git.alpinelinux.org/aports/tree/main/po4a/APKBUILD#n11
   #
   # Disabling tests on Darwin until https://github.com/NixOS/nixpkgs/issues/236560 is resolved.
-  #
-  # Disabling tests on linux (gettext-0.25): https://github.com/mquinson/po4a/issues/580
-  doCheck = false;
+  doCheck = (!stdenv.hostPlatform.isMusl) && (!stdenv.hostPlatform.isDarwin);
 
   checkPhase = ''
     export SGML_CATALOG_FILES=${docbook_sgml_dtd_41}/sgml/dtd/docbook-4.1/docbook.cat
