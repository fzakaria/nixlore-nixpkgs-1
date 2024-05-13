From: "qubitnano" <146656568+qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] eduke32: 0-unstable-2024-02-17 -> 0-unstable-2024-07-26
Date: Mon, 13 May 2024 22:45:09 +0000
Message-ID: <311494.patch.28519824242b@nixpkgs.nixlore.dev>
In-Reply-To: <311494@nixpkgs.nixlore.dev>
References: <311494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311494/commits/28519824242bfed738ffb7cd35b4eb180f1f7018
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ed/eduke32/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ed/eduke32/package.nix b/pkgs/by-name/ed/eduke32/package.nix
index 0d40d52a49c5..204f4777abcc 100644
--- a/pkgs/by-name/ed/eduke32/package.nix
+++ b/pkgs/by-name/ed/eduke32/package.nix
@@ -32,14 +32,14 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "eduke32";
-  version = "0-unstable-2024-02-17";
+  version = "0-unstable-2024-07-26";
 
   src = fetchFromGitLab {
     domain = "voidpoint.io";
     owner = "terminx";
     repo = "eduke32";
-    rev = "8afa42e388e0434b38979fdddc763363717a2727";
-    hash = "sha256-dyZ4JtDBxsTDe9uQDWxJe7M74X7m+5wpEHm+i+s9hwo=";
+    rev = "19c21b9ab10b0c17147c9ad951cc15279ed33f77";
+    hash = "sha256-lwnx2tVjbHouB0vaT7Dh1Ozea8+7Az6e4Wn6HmxDxCo=";
   };
 
   patches = [
@@ -95,6 +95,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   makeFlags = [
     "SDLCONFIG=${SDL2}/bin/sdl2-config"
+    # git rev-list --count HEAD
+    "VC_REV=10593"
+    "VC_HASH=${lib.substring 0 9 finalAttrs.src.rev}"
+    "VC_BRANCH=master"
   ];
 
   buildFlags = [
