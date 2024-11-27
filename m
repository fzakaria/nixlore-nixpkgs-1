From: "Jennifer Graul" <me@netali.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] zammad: use stdenvNoCC
Date: Wed, 27 Nov 2024 08:48:43 +0000
Message-ID: <359530.patch.cdc7b2d51d05@nixpkgs.nixlore.dev>
In-Reply-To: <359530@nixpkgs.nixlore.dev>
References: <359530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359530/commits/cdc7b2d51d0504dc133fce4efd67d27e8159d307
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/za/zammad/package.nix | 4 ++--
 pkgs/by-name/za/zammad/update.nix  | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/za/zammad/package.nix b/pkgs/by-name/za/zammad/package.nix
index 8a053f403c16..45a450653f12 100644
--- a/pkgs/by-name/za/zammad/package.nix
+++ b/pkgs/by-name/za/zammad/package.nix
@@ -1,4 +1,4 @@
-{ stdenv
+{ stdenvNoCC
 , lib
 , nixosTests
 , fetchFromGitHub
@@ -78,7 +78,7 @@ let
   };
 
 in
-stdenv.mkDerivation {
+stdenvNoCC.mkDerivation {
   inherit pname version src;
 
   buildInputs = [
diff --git a/pkgs/by-name/za/zammad/update.nix b/pkgs/by-name/za/zammad/update.nix
index 090fe338941b..ae11e20f0757 100644
--- a/pkgs/by-name/za/zammad/update.nix
+++ b/pkgs/by-name/za/zammad/update.nix
@@ -1,4 +1,4 @@
-{ stdenv
+{ stdenvNoCC
 , lib
 , makeWrapper
 , bundix
@@ -10,7 +10,7 @@
 , yarn2nix
 }:
 
-stdenv.mkDerivation rec {
+stdenvNoCC.mkDerivation rec {
   name = "zammad-update-script";
   installPhase = ''
     mkdir -p $out/bin
