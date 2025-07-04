From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] po4a: disable tests
Date: Fri, 04 Jul 2025 07:17:49 +0000
Message-ID: <422319.patch.0be5477be0b7@nixpkgs.nixlore.dev>
In-Reply-To: <422319@nixpkgs.nixlore.dev>
References: <422319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422319/commits/0be5477be0b7345b58bcfde31f1aa7664ce18d5b
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After a `gettext-0.25` update the tests started failing for CR/LF files:
https://github.com/mquinson/po4a/issues/580

Let's disable the on all platforms.
---
 pkgs/development/perl-modules/Po4a/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/perl-modules/Po4a/default.nix b/pkgs/development/perl-modules/Po4a/default.nix
index 1fae36dfcb77..399149b839f1 100644
--- a/pkgs/development/perl-modules/Po4a/default.nix
+++ b/pkgs/development/perl-modules/Po4a/default.nix
@@ -100,7 +100,9 @@ buildPerlPackage rec {
   # https://git.alpinelinux.org/aports/tree/main/po4a/APKBUILD#n11
   #
   # Disabling tests on Darwin until https://github.com/NixOS/nixpkgs/issues/236560 is resolved.
-  doCheck = (!stdenv.hostPlatform.isMusl) && (!stdenv.hostPlatform.isDarwin);
+  #
+  # Disabling tests on linux (gettext-0.25): https://github.com/mquinson/po4a/issues/580
+  doCheck = false;
 
   checkPhase = ''
     export SGML_CATALOG_FILES=${docbook_sgml_dtd_41}/sgml/dtd/docbook-4.1/docbook.cat
