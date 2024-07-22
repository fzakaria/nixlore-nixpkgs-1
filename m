From: "Mrmaxmeier" <Mrmaxmeier@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libabw: fix build after libxml2 update
Date: Mon, 22 Jul 2024 21:40:52 +0000
Message-ID: <329254.patch.05579c9e51a0@nixpkgs.nixlore.dev>
In-Reply-To: <329254@nixpkgs.nixlore.dev>
References: <329254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329254/commits/05579c9e51a0eacc108c114b82b2236bc8bc04e8
X-GitHub-Login: Mrmaxmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libabw requires zlib, which was previously but no longer propagated by libxml2
---
 pkgs/development/libraries/libabw/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libabw/default.nix b/pkgs/development/libraries/libabw/default.nix
index 3da65787e036..5476b3c7402b 100644
--- a/pkgs/development/libraries/libabw/default.nix
+++ b/pkgs/development/libraries/libabw/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, boost, doxygen, gperf, pkg-config, librevenge, libxml2, perl }:
+{ lib, stdenv, fetchurl, boost, doxygen, gperf, pkg-config, librevenge, libxml2, perl, zlib }:
 
 stdenv.mkDerivation rec {
   pname = "libabw";
@@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
   '';
 
   nativeBuildInputs = [ pkg-config ];
-  buildInputs = [ boost doxygen gperf librevenge libxml2 perl ];
+  buildInputs = [ boost doxygen gperf librevenge libxml2 perl zlib ];
 
   meta = with lib; {
     homepage = "https://wiki.documentfoundation.org/DLP/Libraries/libabw";
