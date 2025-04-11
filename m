From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] keep-sorted: use finalAttrs
Date: Fri, 11 Apr 2025 11:06:46 +0000
Message-ID: <397910.patch.cfe0dd5b45e7@nixpkgs.nixlore.dev>
In-Reply-To: <397910@nixpkgs.nixlore.dev>
References: <397910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397910/commits/cfe0dd5b45e77895707c9ef643bbcd729c51f566
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 pkgs/by-name/ke/keep-sorted/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ke/keep-sorted/package.nix b/pkgs/by-name/ke/keep-sorted/package.nix
index 8faed30348e2..c389a524e0a8 100644
--- a/pkgs/by-name/ke/keep-sorted/package.nix
+++ b/pkgs/by-name/ke/keep-sorted/package.nix
@@ -6,14 +6,14 @@
   versionCheckHook,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "keep-sorted";
   version = "0.6.1";
 
   src = fetchFromGitHub {
     owner = "google";
     repo = "keep-sorted";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-N/fJ0qj7/kQ9Q7ULpQpyhWAWFlnLkTjyNNKg8VhLvi0=";
   };
 
@@ -22,7 +22,7 @@ buildGoModule rec {
   # Inject version string instead of reading version from buildinfo.
   postPatch = ''
     substituteInPlace main.go \
-      --replace-fail 'readVersion())' '"v${version}")'
+      --replace-fail 'readVersion())' '"v${finalAttrs.version}")'
   '';
 
   env.CGO_ENABLED = "0";
@@ -41,11 +41,11 @@ buildGoModule rec {
   passthru.updateScript = nix-update-script { };
 
   meta = {
-    changelog = "https://github.com/google/keep-sorted/releases/tag/v${version}";
+    changelog = "https://github.com/google/keep-sorted/releases/tag/v${finalAttrs.version}";
     description = "Language-agnostic formatter that sorts lines between two markers in a larger file";
     homepage = "https://github.com/google/keep-sorted";
     license = lib.licenses.asl20;
     mainProgram = "keep-sorted";
     maintainers = with lib.maintainers; [ katexochen ];
   };
-}
+})
