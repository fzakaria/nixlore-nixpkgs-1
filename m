From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coreboot-utils: 4.21 -> 4.22
Date: Sat, 18 Nov 2023 16:26:28 +0000
Message-ID: <268329.patch.1e577c7fa255@nixpkgs.nixlore.dev>
In-Reply-To: <268329@nixpkgs.nixlore.dev>
References: <268329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268329/commits/1e577c7fa25547618cc304f8aaffc14468b4d8c3
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes:

https://review.coreboot.org/plugins/gitiles/coreboot/+/refs/tags/4.22/Documentation/releases/coreboot-4.22-relnotes.md
---
 pkgs/tools/misc/coreboot-utils/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/misc/coreboot-utils/default.nix b/pkgs/tools/misc/coreboot-utils/default.nix
index 5af1d23c5442..592ee1251928 100644
--- a/pkgs/tools/misc/coreboot-utils/default.nix
+++ b/pkgs/tools/misc/coreboot-utils/default.nix
@@ -1,7 +1,7 @@
 { lib, stdenv, fetchgit, pkg-config, zlib, pciutils, openssl, coreutils, acpica-tools, makeWrapper, gnugrep, gnused, file, buildEnv }:
 
 let
-  version = "4.21";
+  version = "4.22";
 
   commonMeta = with lib; {
     description = "Various coreboot-related tools";
@@ -11,13 +11,13 @@ let
     platforms = platforms.linux;
   };
 
-  generic = { pname, path ? "util/${pname}", ... }@args: stdenv.mkDerivation (rec {
+  generic = { pname, path ? "util/${pname}", ... }@args: stdenv.mkDerivation (finalAttrs: {
     inherit pname version;
 
     src = fetchgit {
       url = "https://review.coreboot.org/coreboot";
-      rev = "c1386ef6128922f49f93de5690ccd130a26eecf2";
-      sha256 = "sha256-n/bo3hoY7DEP103ftWu3uCLFXEsz+F9rWS22kcF7Ah8=";
+      rev = finalAttrs.version;
+      hash = "sha256-S3w6FMsQrE4J9V44jvC9PUD+JwaH106Rd7LJ09ncdwk=";
     };
 
     enableParallelBuilding = true;
