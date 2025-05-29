From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openbabel: remove dependency on pcre, move swig to nativeBuildInputs
Date: Thu, 29 May 2025 17:20:31 +0000
Message-ID: <412134.patch.063610e7a5ad@nixpkgs.nixlore.dev>
In-Reply-To: <412134@nixpkgs.nixlore.dev>
References: <412134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412134/commits/063610e7a5ad8c59528eb3bb0d32bf5c3defd789
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/openbabel/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/openbabel/default.nix b/pkgs/development/libraries/openbabel/default.nix
index aa0ebe26abd5..8bad13e512a0 100644
--- a/pkgs/development/libraries/openbabel/default.nix
+++ b/pkgs/development/libraries/openbabel/default.nix
@@ -9,7 +9,6 @@
   eigen,
   python3,
   cairo,
-  pcre,
   pkg-config,
   swig,
   rapidjson,
@@ -40,8 +39,6 @@ stdenv.mkDerivation rec {
     eigen
     python3
     cairo
-    pcre
-    swig
     rapidjson
     boost
     maeparser
@@ -50,6 +47,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     cmake
+    swig
     pkg-config
   ];
 
