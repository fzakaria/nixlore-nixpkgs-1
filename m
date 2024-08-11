From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kallisto: Add updateScript
Date: Sun, 11 Aug 2024 22:01:53 +0000
Message-ID: <333996.patch.cf22340a220e@nixpkgs.nixlore.dev>
In-Reply-To: <333996@nixpkgs.nixlore.dev>
References: <333996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333996/commits/cf22340a220ea59cbe762a0317cc4bf3ab3fbc37
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/biology/kallisto/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/science/biology/kallisto/default.nix b/pkgs/applications/science/biology/kallisto/default.nix
index 55c555e387de..7605d5e061e6 100644
--- a/pkgs/applications/science/biology/kallisto/default.nix
+++ b/pkgs/applications/science/biology/kallisto/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub, autoconf, cmake, hdf5, zlib }:
+{ lib, stdenv, fetchFromGitHub, autoconf, cmake, hdf5, zlib, nix-update-script }:
 
 stdenv.mkDerivation rec {
   pname = "kallisto";
@@ -20,6 +20,8 @@ stdenv.mkDerivation rec {
   # Parallel build fails in some cases: https://github.com/pachterlab/kallisto/issues/160
   enableParallelBuilding = false;
 
+  passthru.updateScript = nix-update-script { };
+
   meta = with lib; {
     description = "Program for quantifying abundances of transcripts from RNA-Seq data";
     mainProgram = "kallisto";
