From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] kubescape: move versionCheckHook to correct input
Date: Mon, 07 Jul 2025 11:09:31 +0000
Message-ID: <423172.patch.95c1443784c0@nixpkgs.nixlore.dev>
In-Reply-To: <423172@nixpkgs.nixlore.dev>
References: <423172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423172/commits/95c1443784c0e999686f18850d471ad3eaadf587
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kubescape/package.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ku/kubescape/package.nix b/pkgs/by-name/ku/kubescape/package.nix
index bb7edef00de8..bf04a4fd00fb 100644
--- a/pkgs/by-name/ku/kubescape/package.nix
+++ b/pkgs/by-name/ku/kubescape/package.nix
@@ -29,10 +29,7 @@ buildGoModule (finalAttrs: {
 
   subPackages = [ "." ];
 
-  nativeBuildInputs = [
-    installShellFiles
-    versionCheckHook
-  ];
+  nativeBuildInputs = [ installShellFiles ];
 
   nativeCheckInputs = [
     git
@@ -78,8 +75,8 @@ buildGoModule (finalAttrs: {
         --zsh <(${kubescape}/bin/kubescape completion zsh)
     '';
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
-
   versionCheckProgramArg = "version";
 
   meta = {
