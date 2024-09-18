From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-serve: 0.2-e4675e38 -> 0-unstable-2024-09-18 (switch to nix-community fork)
Date: Wed, 18 Sep 2024 08:24:27 +0000
Message-ID: <342754.patch.d6d80d046657@nixpkgs.nixlore.dev>
In-Reply-To: <342754@nixpkgs.nixlore.dev>
References: <342754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342754/commits/d6d80d046657bdc07a8198941079f79fa0682d50
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/nix-community/nix-serve/compare/e4675e38ab54942e351c7686e40fabec822120b9...f2529a143bc6a41471e0374a983211552223aba8
---
 .../package-management/nix-serve/default.nix  | 19 +++++++++----------
 pkgs/top-level/all-packages.nix               |  4 +---
 2 files changed, 10 insertions(+), 13 deletions(-)

diff --git a/pkgs/tools/package-management/nix-serve/default.nix b/pkgs/tools/package-management/nix-serve/default.nix
index 018fe9ffb89f..b11c572be268 100644
--- a/pkgs/tools/package-management/nix-serve/default.nix
+++ b/pkgs/tools/package-management/nix-serve/default.nix
@@ -8,19 +8,15 @@
 , nixosTests
 }:
 
-let
-  rev = "e4675e38ab54942e351c7686e40fabec822120b9";
-  sha256 = "1wm24p6pkxl1d7hrvf4ph6mwzawvqi22c60z9xzndn5xfyr4v0yr";
-in
-
 stdenv.mkDerivation {
   pname = "nix-serve";
-  version = "0.2-${lib.substring 0 7 rev}";
+  version = "0-unstable-2024-09-18";
 
   src = fetchFromGitHub {
-    owner = "edolstra";
+    owner = "nix-community";
     repo = "nix-serve";
-    inherit rev sha256;
+    rev = "f2529a143bc6a41471e0374a983211552223aba8";
+    sha256 = "sha256-5fxrCEjx2ej0uvqDSFdQPD1LIpJ6jmbenjsX5SFiuuQ=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
@@ -41,9 +37,12 @@ stdenv.mkDerivation {
   };
 
   meta = with lib; {
-    homepage = "https://github.com/edolstra/nix-serve";
+    homepage = "https://github.com/nix-community/nix-serve";
     description = "Utility for sharing a Nix store as a binary cache";
-    maintainers = [ maintainers.eelco ];
+    maintainers = [
+      maintainers.eelco
+      maintainers.mic92
+    ];
     license = licenses.lgpl21;
     platforms = nix.meta.platforms;
     mainProgram = "nix-serve";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 40c6d9c5fc75..471211a1bc1a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -38020,9 +38020,7 @@ with pkgs;
 
   nixpkgs-review = callPackage ../tools/package-management/nixpkgs-review { };
 
-  nix-serve = callPackage ../tools/package-management/nix-serve {
-    nix = nixVersions.nix_2_18;
-  };
+  nix-serve = callPackage ../tools/package-management/nix-serve { };
 
   nix-serve-ng = haskell.lib.compose.justStaticExecutables haskellPackages.nix-serve-ng;
 
