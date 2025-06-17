From: "Victor Luft" <victor@luft.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] use `local` GOTOOLCHAIN for docker-machine-*
Date: Tue, 17 Jun 2025 14:43:39 +0000
Message-ID: <417563.patch.4f47440a8918@nixpkgs.nixlore.dev>
In-Reply-To: <417563@nixpkgs.nixlore.dev>
References: <417563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417563/commits/4f47440a891845d0b2349b47ac956b4f0634a2d4
X-GitHub-Login: victorluft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/docker-machine/hyperkit.nix        | 1 +
 .../networking/cluster/docker-machine/kvm2.nix            | 8 +++++---
 2 files changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/cluster/docker-machine/hyperkit.nix b/pkgs/applications/networking/cluster/docker-machine/hyperkit.nix
index a0ebcefe31ed..9d164878dfce 100644
--- a/pkgs/applications/networking/cluster/docker-machine/hyperkit.nix
+++ b/pkgs/applications/networking/cluster/docker-machine/hyperkit.nix
@@ -12,6 +12,7 @@ buildGoModule rec {
     buildInputs
     vendorHash
     doCheck
+    postPatch
     ;
 
   pname = "docker-machine-hyperkit";
diff --git a/pkgs/applications/networking/cluster/docker-machine/kvm2.nix b/pkgs/applications/networking/cluster/docker-machine/kvm2.nix
index 803f7033bc23..bf4bb2734f42 100644
--- a/pkgs/applications/networking/cluster/docker-machine/kvm2.nix
+++ b/pkgs/applications/networking/cluster/docker-machine/kvm2.nix
@@ -16,9 +16,11 @@ buildGoModule rec {
 
   pname = "docker-machine-kvm2";
 
-  postPatch = ''
-    sed -i '/GOARCH=$*/d' Makefile
-  '';
+  postPatch =
+    minikube.postPatch
+    + ''
+      sed -i '/GOARCH=$*/d' Makefile
+    '';
 
   buildPhase = ''
     make docker-machine-driver-kvm2 COMMIT=${src.rev}
