From: "Daniel Nagy" <danielnagy@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] argocd: use testers.testVersion
Date: Tue, 25 Mar 2025 15:47:34 +0000
Message-ID: <393116.patch.ae452f88b586@nixpkgs.nixlore.dev>
In-Reply-To: <393116@nixpkgs.nixlore.dev>
References: <393116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393116/commits/ae452f88b5868a87ad68fe2d4b7ab13c5792a57c
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/argocd/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ar/argocd/package.nix b/pkgs/by-name/ar/argocd/package.nix
index 0b0d85615502..589550bb0154 100644
--- a/pkgs/by-name/ar/argocd/package.nix
+++ b/pkgs/by-name/ar/argocd/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   installShellFiles,
   stdenv,
+  testers,
 }:
 
 buildGoModule (finalAttrs: {
@@ -52,10 +53,11 @@ buildGoModule (finalAttrs: {
     runHook postInstall
   '';
 
-  doInstallCheck = true;
-  installCheckPhase = ''
-    $out/bin/argocd version --client | grep v${finalAttrs.version} > /dev/null
-  '';
+  passthru.tests.version = testers.testVersion {
+    package = finalAttrs.finalPackage;
+    command = "argocd version --client";
+    version = "v${finalAttrs.version}";
+  };
 
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd argocd \
