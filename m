From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git: drop cpio from buildInputs
Date: Thu, 20 Mar 2025 21:03:07 +0000
Message-ID: <391664.patch.d71708068455@nixpkgs.nixlore.dev>
In-Reply-To: <391664@nixpkgs.nixlore.dev>
References: <391664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391664/commits/d717080684551bbaf0324efb85847d96924d688f
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This dependency was added 17 years ago in 2d5d5458182d26d67c8a5fe81f397813d576dedb, as `git clone` depended on it in git 1.5.4.4.

Checking the git 1.5.6 release notes [1], cpio is no longer a used deependency. `nix why-depends --precise`, build logs and code search in the git/git repo agree. Dropping cpio is basically a noop and reduces closure size, though the change in the derivation does cause rebuilds.

[1] https://github.com/git/git/blob/683c54c999c301c2cd6f715c411407c413b1d84e/Documentation/RelNotes/1.5.6.adoc?plain=1#L21

Co-authored-by: K900 <me@0upti.me>
---
 pkgs/applications/version-management/git/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/version-management/git/default.nix b/pkgs/applications/version-management/git/default.nix
index 5bbc91ca82b3..35ebfd6449cc 100644
--- a/pkgs/applications/version-management/git/default.nix
+++ b/pkgs/applications/version-management/git/default.nix
@@ -1,5 +1,5 @@
 { fetchurl, lib, stdenv, buildPackages
-, curl, openssl, zlib-ng, expat, perlPackages, python3, gettext, cpio
+, curl, openssl, zlib-ng, expat, perlPackages, python3, gettext
 , gnugrep, gnused, gawk, coreutils # needed at runtime by git-filter-branch etc
 , openssh, pcre2, bash
 , asciidoc, texinfo, xmlto, docbook2x, docbook_xsl, docbook_xml_dtd_45
@@ -83,7 +83,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [ deterministic-host-uname gettext perlPackages.perl makeWrapper pkg-config ]
     ++ lib.optionals withManual [ asciidoc texinfo xmlto docbook2x
          docbook_xsl docbook_xml_dtd_45 libxslt ];
-  buildInputs = [ curl openssl zlib-ng expat cpio (if stdenv.hostPlatform.isFreeBSD then libiconvReal else libiconv) bash ]
+  buildInputs = [ curl openssl zlib-ng expat (if stdenv.hostPlatform.isFreeBSD then libiconvReal else libiconv) bash ]
     ++ lib.optionals perlSupport [ perlPackages.perl ]
     ++ lib.optionals guiSupport [tcl tk]
     ++ lib.optionals withpcre2 [ pcre2 ]
