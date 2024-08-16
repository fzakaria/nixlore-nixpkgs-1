From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] man-db: use libiconvReal on FreeBSD
Date: Fri, 16 Aug 2024 01:05:11 +0000
Message-ID: <334985.patch.f80f5263194c@nixpkgs.nixlore.dev>
In-Reply-To: <334985@nixpkgs.nixlore.dev>
References: <334985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334985/commits/f80f5263194ca2d7fc1735ff5080869ae130e268
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

man-db has extremely strict requirements about the behavior of iconv,
since it bundles a copycat script manconv. Not every iconv is
appropriate for this, so use the "real" one on the bad platforms.
---
 pkgs/tools/misc/man-db/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/man-db/default.nix b/pkgs/tools/misc/man-db/default.nix
index 9e717cad275a..894481fc3fd4 100644
--- a/pkgs/tools/misc/man-db/default.nix
+++ b/pkgs/tools/misc/man-db/default.nix
@@ -5,6 +5,7 @@
 , gzip
 , lib
 , libiconv
+, libiconvReal
 , libpipeline
 , makeWrapper
 , nixosTests
@@ -28,8 +29,9 @@ stdenv.mkDerivation rec {
 
   strictDeps = true;
   nativeBuildInputs = [ autoreconfHook groff makeWrapper pkg-config zstd ];
-  buildInputs = [ libpipeline db groff ]; # (Yes, 'groff' is both native and build input)
-  nativeCheckInputs = [ libiconv /* for 'iconv' binary */ ];
+  buildInputs = [ libpipeline db groff ] # (Yes, 'groff' is both native and build input)
+    ++ lib.optional stdenv.isFreeBSD libiconvReal;
+  nativeCheckInputs = [ (if stdenv.isFreeBSD then libiconvReal else libiconv) ]; # for 'iconv' binary; make very sure it matches buildinput libiconv
 
   patches = [
     ./systemwide-man-db-conf.patch
