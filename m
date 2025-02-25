From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fish-lsp: 1.0.8-1 -> 1.0.8-4
Date: Tue, 25 Feb 2025 18:10:20 +0000
Message-ID: <385076.patch.5c22fc7391ce@nixpkgs.nixlore.dev>
In-Reply-To: <385076@nixpkgs.nixlore.dev>
References: <385076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385076/commits/5c22fc7391ce30f87e9aa2671f13b427e691c69c
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Pol Dellaiera <pol.dellaiera@protonmail.com>
---
 pkgs/by-name/fi/fish-lsp/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fi/fish-lsp/package.nix b/pkgs/by-name/fi/fish-lsp/package.nix
index 4d49b1f33685..1fd36a8edffb 100644
--- a/pkgs/by-name/fi/fish-lsp/package.nix
+++ b/pkgs/by-name/fi/fish-lsp/package.nix
@@ -15,18 +15,18 @@
 }:
 stdenv.mkDerivation rec {
   pname = "fish-lsp";
-  version = "1.0.8-1";
+  version = "1.0.8-4";
 
   src = fetchFromGitHub {
     owner = "ndonfris";
     repo = "fish-lsp";
     tag = "v${version}";
-    hash = "sha256-u125EZXQEouVbmJuoW3KNDNqLB5cS/TzblXraClcw6Q=";
+    hash = "sha256-rtogxbcnmOEFT1v7aK+pzt9Z4B2O4rFwH3pTNVLTxiA=";
   };
 
   yarnOfflineCache = fetchYarnDeps {
     yarnLock = src + "/yarn.lock";
-    hash = "sha256-hHw7DbeqaCapqx4dK5Y3sPut94ist9JOU8g9dd6gBdo=";
+    hash = "sha256-83QhVDG/zyMbHJbV48m84eimXejLKdeVrdk1uZjI8bk=";
   };
 
   nativeBuildInputs = [
@@ -45,6 +45,11 @@ stdenv.mkDerivation rec {
     yarn --offline compile
   '';
 
+  # We do it in postPatch, since it needs to be fixed before buildPhase
+  postPatch = ''
+    patchShebangs bin/fish-lsp
+  '';
+
   installPhase = ''
     runHook preInstall
 
