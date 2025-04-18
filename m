From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] gleam: remove useFetchCargoVendor
Date: Fri, 18 Apr 2025 02:32:20 +0000
Message-ID: <399635.patch.d07349bcfd8e@nixpkgs.nixlore.dev>
In-Reply-To: <399635@nixpkgs.nixlore.dev>
References: <399635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399635/commits/d07349bcfd8e8f8195bcd1faf7ed168086d6a535
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/gleam/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/gleam/default.nix b/pkgs/development/compilers/gleam/default.nix
index 61653aef31eb..efdd12a997d4 100644
--- a/pkgs/development/compilers/gleam/default.nix
+++ b/pkgs/development/compilers/gleam/default.nix
@@ -23,6 +23,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-0qK9dWkKnoXbIIBMN3p5noPEke/bgC8Bjtmf6lwtyr4=";
   };
 
+  cargoHash = "sha256-EoRu8p6cUe1li54nVUkf+3qywIsDXh4ptIVLluJ3eFs=";
+
   nativeBuildInputs = [
     git
     pkg-config
@@ -34,9 +36,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = [ openssl ];
 
-  useFetchCargoVendor = true;
-  cargoHash = "sha256-EoRu8p6cUe1li54nVUkf+3qywIsDXh4ptIVLluJ3eFs=";
-
   checkFlags = [
     # Makes a network request
     "--skip=tests::echo::echo_dict"
