From: "Kurt" <10924313+Kurt108@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kustomize-sops: make the binary ksops available to be able to use it as a exec-function by kustomize
Date: Wed, 11 Jun 2025 10:21:12 +0000
Message-ID: <415811.patch.6db9c8b48ebe@nixpkgs.nixlore.dev>
In-Reply-To: <415811@nixpkgs.nixlore.dev>
References: <415811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415811/commits/6db9c8b48ebe36fe1c8f8910c28abc1677ef2769
X-GitHub-Login: Kurt108
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix
---
 pkgs/development/tools/kustomize/kustomize-sops.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/kustomize/kustomize-sops.nix b/pkgs/development/tools/kustomize/kustomize-sops.nix
index 9db6c4d19ccf..6c488aca8329 100644
--- a/pkgs/development/tools/kustomize/kustomize-sops.nix
+++ b/pkgs/development/tools/kustomize/kustomize-sops.nix
@@ -18,10 +18,10 @@ buildGoModule rec {
   vendorHash = "sha256-UyDW4WgDgEygMxrxbCATxlPk9KAuc9lO/ldSFyydZUA=";
 
   installPhase = ''
-    mkdir -p $out/lib/viaduct.ai/v1/ksops/
-    mkdir -p $out/lib/viaduct.ai/v1/ksops-exec/
+    mkdir -p $out/lib/viaduct.ai/v1/ksops/ $out/lib/viaduct.ai/v1/ksops-exec/ $out/bin
     mv $GOPATH/bin/kustomize-sops $out/lib/viaduct.ai/v1/ksops/ksops
     ln -s $out/lib/viaduct.ai/v1/ksops/ksops $out/lib/viaduct.ai/v1/ksops-exec/ksops-exec
+    ln -s $out/lib/viaduct.ai/v1/ksops/ksops $out/bin/ksops
   '';
 
   # Tests are broken in a nix environment
