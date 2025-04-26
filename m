From: "FKouhai" <frandres00@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] argocd: automate kubectl version to use in ldflags
Date: Sat, 26 Apr 2025 13:31:58 +0000
Message-ID: <402029.patch.8970ef98e74b@nixpkgs.nixlore.dev>
In-Reply-To: <402029@nixpkgs.nixlore.dev>
References: <402029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402029/commits/8970ef98e74ba431ae3805bdd9100e4a57583b39
X-GitHub-Login: FKouhai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/argocd/package.nix | 25 ++++++++++++++-----------
 1 file changed, 14 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ar/argocd/package.nix b/pkgs/by-name/ar/argocd/package.nix
index 8a13bb3ffe36..9a28932443ce 100644
--- a/pkgs/by-name/ar/argocd/package.nix
+++ b/pkgs/by-name/ar/argocd/package.nix
@@ -3,6 +3,7 @@
   buildGoModule,
   fetchFromGitHub,
   installShellFiles,
+  nix-update-script,
   stdenv,
 }:
 
@@ -26,25 +27,27 @@ buildGoModule rec {
 
   ldflags =
     let
-      package_url = "github.com/argoproj/argo-cd/v2/common";
+      packageUrl = "github.com/argoproj/argo-cd/v2/common";
     in
     [
       "-s"
       "-w"
-      "-X ${package_url}.version=${version}"
-      "-X ${package_url}.buildDate=unknown"
-      "-X ${package_url}.gitCommit=${src.rev}"
-      "-X ${package_url}.gitTag=${src.rev}"
-      "-X ${package_url}.gitTreeState=clean"
-      "-X ${package_url}.kubectlVersion=v0.31.2"
-      # NOTE: Update kubectlVersion when upgrading this package with
-      # https://github.com/search?q=repo%3Aargoproj%2Fargo-cd+%22k8s.io%2Fkubectl%22+path%3Ago.mod&type=code
-      # Per https://github.com/search?q=repo%3Aargoproj%2Fargo-cd+%22KUBECTL_VERSION%3D%22+path%3AMakefile&type=code
-      # Will need a way to automate it :P
+      "-X ${packageUrl}.version=${version}"
+      "-X ${packageUrl}.buildDate=unknown"
+      "-X ${packageUrl}.gitCommit=${src.rev}"
+      "-X ${packageUrl}.gitTag=${src.rev}"
+      "-X ${packageUrl}.gitTreeState=clean"
     ];
 
   nativeBuildInputs = [ installShellFiles ];
 
+  # set ldflag for kubectlVersion since it is needed for argo
+  # Per https://github.com/search?q=repo%3Aargoproj%2Fargo-cd+%22KUBECTL_VERSION%3D%22+path%3AMakefile&type=code
+  prePatch = ''
+    export KUBECTL_VERSION=$(grep 'k8s.io/kubectl v' go.mod | cut -f 2 -d " " | cut -f 1 -d "=" )
+    echo using $KUBECTL_VERSION
+    ldflags="''${ldflags} -X github.com/argoproj/argo-cd/v2/common.kubectlVersion=''${KUBECTL_VERSION}"
+  '';
   installPhase = ''
     runHook preInstall
     mkdir -p $out/bin
