From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hedgedoc-cli: 1.0 -> 1.0-unstable-2025-05-01
Date: Thu, 01 May 2025 16:32:37 +0000
Message-ID: <403351.patch.5e274a3b591d@nixpkgs.nixlore.dev>
In-Reply-To: <403351@nixpkgs.nixlore.dev>
References: <403351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403351/commits/5e274a3b591dac7a237a3c4922bbc026bffd5b61
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix https://github.com/NixOS/nixpkgs/issues/403003
---
 pkgs/by-name/he/hedgedoc-cli/package.nix | 35 ++++++++++++------------
 1 file changed, 18 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/he/hedgedoc-cli/package.nix b/pkgs/by-name/he/hedgedoc-cli/package.nix
index 78eb00563a88..8585407a45d3 100644
--- a/pkgs/by-name/he/hedgedoc-cli/package.nix
+++ b/pkgs/by-name/he/hedgedoc-cli/package.nix
@@ -2,35 +2,31 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  makeWrapper,
+  makeBinaryWrapper,
   wget,
   jq,
   curl,
 }:
 
-let
-  version = "1.0";
-in
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "hedgedoc-cli";
-  inherit version;
+  version = "1.0-unstable-2025-05-01";
 
   src = fetchFromGitHub {
     owner = "hedgedoc";
     repo = "cli";
-    rev = "v${version}";
-    sha256 = "uz+lkRRUTRr8WR295esNEbgjlZ/Em7mBk6Nx0BWLfg4=";
+    rev = "defeac80ca97fedcb19bdcddc516fd8f6e55fe8c";
+    hash = "sha256-7E5Ka6SEPRg2O4+bJ6g3gSDMLnPMzg5Lbslgvt6gNEg=";
   };
 
   nativeBuildInputs = [
-    makeWrapper
+    makeBinaryWrapper
   ];
 
   installPhase = ''
     runHook preInstall
-    mkdir -p $out/bin
-    cp $src/bin/codimd $out/bin
-    wrapProgram $out/bin/codimd \
+
+    makeWrapper $src/bin/codimd $out/bin/hedgedoc-cli \
       --prefix PATH : ${
         lib.makeBinPath [
           jq
@@ -38,18 +34,23 @@ stdenv.mkDerivation {
           curl
         ]
       }
-    ln -s $out/bin/codimd $out/bin/hedgedoc-cli
+
     runHook postInstall
   '';
 
   checkPhase = ''
+    runHook preCheck
+
     hedgedoc-cli help
+
+    runHook postCheck
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Hedgedoc CLI";
     homepage = "https://github.com/hedgedoc/cli";
-    license = licenses.agpl3Only;
-    maintainers = with maintainers; [ drupol ];
+    license = lib.licenses.agpl3Only;
+    mainProgram = "hedgedoc-cli";
+    maintainers = with lib.maintainers; [ drupol ];
   };
-}
+})
