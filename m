From: "Daniel Nagy" <danielnagy@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] argocd: use finalAttrs pattern
Date: Tue, 25 Mar 2025 15:47:33 +0000
Message-ID: <393116.patch.e58904518138@nixpkgs.nixlore.dev>
In-Reply-To: <393116@nixpkgs.nixlore.dev>
References: <393116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393116/commits/e58904518138becfe339b6c1b96b2e25b801ee30
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/argocd/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ar/argocd/package.nix b/pkgs/by-name/ar/argocd/package.nix
index 6edd23f25c7f..0b0d85615502 100644
--- a/pkgs/by-name/ar/argocd/package.nix
+++ b/pkgs/by-name/ar/argocd/package.nix
@@ -6,14 +6,14 @@
   stdenv,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "argocd";
   version = "2.14.7";
 
   src = fetchFromGitHub {
     owner = "argoproj";
     repo = "argo-cd";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-ilXJWPvu3qwzuUN6AsQNyzrTHdQO51IFZcvZiQ/+/tU=";
   };
 
@@ -31,10 +31,10 @@ buildGoModule rec {
     [
       "-s"
       "-w"
-      "-X ${package_url}.version=${version}"
+      "-X ${package_url}.version=${finalAttrs.version}"
       "-X ${package_url}.buildDate=unknown"
-      "-X ${package_url}.gitCommit=${src.rev}"
-      "-X ${package_url}.gitTag=${src.rev}"
+      "-X ${package_url}.gitCommit=v${finalAttrs.version}"
+      "-X ${package_url}.gitTag=v${finalAttrs.version}"
       "-X ${package_url}.gitTreeState=clean"
       "-X ${package_url}.kubectlVersion=v0.31.2"
       # NOTE: Update kubectlVersion when upgrading this package with
@@ -54,7 +54,7 @@ buildGoModule rec {
 
   doInstallCheck = true;
   installCheckPhase = ''
-    $out/bin/argocd version --client | grep ${src.rev} > /dev/null
+    $out/bin/argocd version --client | grep v${finalAttrs.version} > /dev/null
   '';
 
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
@@ -76,4 +76,4 @@ buildGoModule rec {
       qjoly
     ];
   };
-}
+})
