From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] kubescape: move to finalAttrs pattern
Date: Mon, 07 Jul 2025 11:09:28 +0000
Message-ID: <423172.patch.e0c8b1ac8849@nixpkgs.nixlore.dev>
In-Reply-To: <423172@nixpkgs.nixlore.dev>
References: <423172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423172/commits/e0c8b1ac88493b4b0691f939f915cd2d43c75c5b
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also leverage `lib.versions.major` to extract the major version
for referencing the go module version when setting version number
---
 pkgs/by-name/ku/kubescape/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ku/kubescape/package.nix b/pkgs/by-name/ku/kubescape/package.nix
index f0990bd60f52..71bf911ab05a 100644
--- a/pkgs/by-name/ku/kubescape/package.nix
+++ b/pkgs/by-name/ku/kubescape/package.nix
@@ -7,14 +7,14 @@
   versionCheckHook,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "kubescape";
   version = "3.0.35";
 
   src = fetchFromGitHub {
     owner = "kubescape";
     repo = "kubescape";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-in+IURIUpHx5U0FeO0nCYF2/rsroHszUzXb/TThoFEI=";
     fetchSubmodules = true;
   };
@@ -36,7 +36,7 @@ buildGoModule rec {
   ldflags = [
     "-s"
     "-w"
-    "-X=github.com/kubescape/kubescape/v3/core/cautils.BuildNumber=v${version}"
+    "-X=github.com/kubescape/kubescape/v${lib.versions.major finalAttrs.version}/core/cautils.BuildNumber=v${finalAttrs.version}"
   ];
 
   preCheck = ''
@@ -73,7 +73,7 @@ buildGoModule rec {
   meta = {
     description = "Tool for testing if Kubernetes is deployed securely";
     homepage = "https://github.com/kubescape/kubescape";
-    changelog = "https://github.com/kubescape/kubescape/releases/tag/v${version}";
+    changelog = "https://github.com/kubescape/kubescape/releases/tag/v${finalAttrs.version}";
     longDescription = ''
       Kubescape is the first open-source tool for testing if Kubernetes is
       deployed securely according to multiple frameworks: regulatory, customized
@@ -92,4 +92,4 @@ buildGoModule rec {
     ];
     mainProgram = "kubescape";
   };
-}
+})
