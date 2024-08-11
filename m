From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kallisto: Add updateScript
Date: Sun, 11 Aug 2024 22:05:19 +0000
Message-ID: <333998.patch.0d1057ac2bde@nixpkgs.nixlore.dev>
In-Reply-To: <333998@nixpkgs.nixlore.dev>
References: <333998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333998/commits/0d1057ac2bde1f31229a0800348f5f4ba0813a95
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
