From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] autoconf-archive: Fix build on FreeBSD
Date: Tue, 14 May 2024 22:38:05 +0000
Message-ID: <311760.patch.170b5e9acbb9@nixpkgs.nixlore.dev>
In-Reply-To: <311760@nixpkgs.nixlore.dev>
References: <311760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311760/commits/170b5e9acbb90000a62245c1857774b8ddf84db6
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/autoconf-archive/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/misc/autoconf-archive/default.nix b/pkgs/development/tools/misc/autoconf-archive/default.nix
index 3fbfabcee265..63dfcacd014c 100644
--- a/pkgs/development/tools/misc/autoconf-archive/default.nix
+++ b/pkgs/development/tools/misc/autoconf-archive/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, xz }:
+{ lib, stdenv, fetchurl, xz, texinfo }:
 
 stdenv.mkDerivation rec {
   pname = "autoconf-archive";
@@ -13,6 +13,10 @@ stdenv.mkDerivation rec {
   enableParallelBuilding = true;
 
   buildInputs = [ xz ];
+  # texinfo being required on FreeBSD precipitates from the autotoolsAbspathHook.
+  # by patching the impure uname path on the FreeBSD code path, this triggers a
+  # file-was-modified check which rebuilds some doc information requiring texinfo.
+  nativeBuildInputs = lib.optionals stdenv.buildPlatform.isFreeBSD [ texinfo ];
 
   meta = with lib; {
     description = "Archive of autoconf m4 macros";
