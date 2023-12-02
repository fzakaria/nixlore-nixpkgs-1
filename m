From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/40] eztrace: depend on elfutils instead of unmaintained libelf
Date: Sat, 02 Dec 2023 01:52:12 +0000
Message-ID: <271568.patch.34850bf9744f@nixpkgs.nixlore.dev>
In-Reply-To: <271568@nixpkgs.nixlore.dev>
References: <271568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271568/commits/34850bf9744ff6d3b87281c302eeb57ba85ecdeb
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See nixos/nixpkgs#271473

I see there's version 2.1 released for this package. Maybe I should maintain it.
---
 pkgs/development/tools/profiling/EZTrace/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/profiling/EZTrace/default.nix b/pkgs/development/tools/profiling/EZTrace/default.nix
index e05e61f60339..fd78bd241e3e 100644
--- a/pkgs/development/tools/profiling/EZTrace/default.nix
+++ b/pkgs/development/tools/profiling/EZTrace/default.nix
@@ -2,7 +2,7 @@
   stdenv,
   fetchFromGitLab,
   gfortran,
-  libelf,
+  elfutils,
   libiberty,
   zlib,
   # Once https://gitlab.com/eztrace/eztrace/-/issues/41
@@ -25,7 +25,7 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [ gfortran autoreconfHook ];
-  buildInputs = [ libelf libiberty zlib libbfd_2_38 libopcodes_2_38 ];
+  buildInputs = [ elfutils libiberty zlib libbfd_2_38 libopcodes_2_38 ];
 
   meta = with lib; {
     description = "Tool that aims at generating automatically execution trace from HPC programs";
