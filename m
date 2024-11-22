From: "Zane Dufour" <zane@znd4.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] argocd: upgrade to 2.13.1 and add fish completions
Date: Fri, 22 Nov 2024 22:31:11 +0000
Message-ID: <358264.patch.7bdcb64af8b6@nixpkgs.nixlore.dev>
In-Reply-To: <358264@nixpkgs.nixlore.dev>
References: <358264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358264/commits/7bdcb64af8b662154121a36a543b594b1aa620ea
X-GitHub-Login: znd4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Stefan Frijters <sfrijters@gmail.com>
---
 pkgs/by-name/ar/argocd/package.nix | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ar/argocd/package.nix b/pkgs/by-name/ar/argocd/package.nix
index 3fbe1924e956..85a15d028f54 100644
--- a/pkgs/by-name/ar/argocd/package.nix
+++ b/pkgs/by-name/ar/argocd/package.nix
@@ -1,18 +1,18 @@
-{ lib, buildGoModule, fetchFromGitHub, installShellFiles }:
+{ lib, buildGoModule, fetchFromGitHub, installShellFiles, stdenv }:
 
 buildGoModule rec {
   pname = "argocd";
-  version = "2.12.6";
+  version = "2.13.1";
 
   src = fetchFromGitHub {
     owner = "argoproj";
     repo = "argo-cd";
     rev = "v${version}";
-    hash = "sha256-Lu0RUCSOrNNQ17CZGv/+ic3jPz4+3433JjwnjVzYzF4=";
+    hash = "sha256-0qL9CnEwEp7sJK7u6EKHVFY/hH8lTb182HZ3r+9nIyQ=";
   };
 
   proxyVendor = true; # darwin/linux hash mismatch
-  vendorHash = "sha256-8BX0QErfe2mxTbIToNgZ3U9OtpIy887936U68Qr+3W0=";
+  vendorHash = "sha256-p+9Q9VOdN7v7iK5oaO5f+B1iyOwVdk672zQsYsrb398=";
 
   # Set target as ./cmd per cli-local
   # https://github.com/argoproj/argo-cd/blob/master/Makefile#L227
@@ -27,10 +27,10 @@ buildGoModule rec {
       "-X ${package_url}.gitCommit=${src.rev}"
       "-X ${package_url}.gitTag=${src.rev}"
       "-X ${package_url}.gitTreeState=clean"
-      "-X ${package_url}.kubectlVersion=v0.24.2"
+      "-X ${package_url}.kubectlVersion=v0.31.2"
       # NOTE: Update kubectlVersion when upgrading this package with
-      # https://github.com/argoproj/argo-cd/blob/v${version}/go.mod#L95
-      # Per https://github.com/argoproj/argo-cd/blob/master/Makefile#L18
+      # https://github.com/search?q=repo%3Aargoproj%2Fargo-cd+%22k8s.io%2Fkubectl%22+path%3Ago.mod&type=code
+      # Per https://github.com/search?q=repo%3Aargoproj%2Fargo-cd+%22KUBECTL_VERSION%3D%22+path%3AMakefile&type=code
       # Will need a way to automate it :P
     ];
 
@@ -48,9 +48,10 @@ buildGoModule rec {
     $out/bin/argocd version --client | grep ${src.rev} > /dev/null
   '';
 
-  postInstall = ''
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd argocd \
       --bash <($out/bin/argocd completion bash) \
+      --fish <($out/bin/argocd completion fish) \
       --zsh <($out/bin/argocd completion zsh)
   '';
 
