From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dssp: 4.4.11 -> 4.5.0
Date: Mon, 21 Apr 2025 21:44:47 +0000
Message-ID: <400656.patch.2c5f4e2e183f@nixpkgs.nixlore.dev>
In-Reply-To: <400656@nixpkgs.nixlore.dev>
References: <400656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400656/commits/2c5f4e2e183f6c05ea22232e8b1a614a0832b41a
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/PDB-REDO/dssp/compare/refs/tags/v4.4.11...refs/tags/v4.5.0

Changelog: https://github.com/PDB-REDO/dssp/releases/tag/v4.5.0
---
 pkgs/by-name/ds/dssp/package.nix | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ds/dssp/package.nix b/pkgs/by-name/ds/dssp/package.nix
index f746d83294a2..78ef72ce864a 100644
--- a/pkgs/by-name/ds/dssp/package.nix
+++ b/pkgs/by-name/ds/dssp/package.nix
@@ -11,18 +11,16 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "dssp";
-  version = "4.4.11";
+  version = "4.5.0";
 
   src = fetchFromGitHub {
     owner = "PDB-REDO";
     repo = "dssp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7L9pdKWDa/g/r+cuou2b0pqS559qwuwHBBhDDhvM7VE=";
+    hash = "sha256-UE97bdSx41K962TqXLlKsp8oDnBBX7uXqsfIzhWjsTI=";
   };
 
-  nativeBuildInputs = [
-    cmake
-  ];
+  nativeBuildInputs = [ cmake ];
 
   buildInputs = [
     eigen
@@ -31,13 +29,13 @@ stdenv.mkDerivation (finalAttrs: {
     zlib
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Calculate the most likely secondary structure assignment given the 3D structure of a protein";
     mainProgram = "mkdssp";
     homepage = "https://github.com/PDB-REDO/dssp";
     changelog = "https://github.com/PDB-REDO/dssp/releases/tag/v${finalAttrs.version}";
-    license = licenses.bsd2;
-    maintainers = with maintainers; [ natsukium ];
-    platforms = platforms.unix;
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ natsukium ];
+    platforms = lib.platforms.unix;
   };
 })
