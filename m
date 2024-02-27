From: "Sanskarzz" <sanskar.gur@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] updated rec to finalAttrs
Date: Tue, 27 Feb 2024 17:36:17 +0000
Message-ID: <291892.patch.9e00e2a8a1ed@nixpkgs.nixlore.dev>
In-Reply-To: <291892@nixpkgs.nixlore.dev>
References: <291892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291892/commits/9e00e2a8a1ed4dfcb1278ea0ac802e62e9672c31
X-GitHub-Login: Sanskarzz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sanskarzz <sanskar.gur@gmail.com>
---
 .../networking/cluster/kyverno-chainsaw/default.nix       | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/cluster/kyverno-chainsaw/default.nix b/pkgs/applications/networking/cluster/kyverno-chainsaw/default.nix
index f350b42568bd..e0283faaf6bb 100644
--- a/pkgs/applications/networking/cluster/kyverno-chainsaw/default.nix
+++ b/pkgs/applications/networking/cluster/kyverno-chainsaw/default.nix
@@ -1,6 +1,6 @@
 { lib, buildGoModule, fetchFromGitHub }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "kyverno-chainsaw";
   version = "0.1.6";
   cli = "chainsaw";
@@ -8,7 +8,7 @@ buildGoModule rec {
   src = fetchFromGitHub {
     owner = "kyverno";
     repo = "chainsaw";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-14swkcv70qn1ka0pb3za9a4r15shm1aw93by2k3b1kx3qdar1bcs";
   };
 
@@ -24,9 +24,9 @@ buildGoModule rec {
   meta = with lib; {
     description = "Chainsaw is a tool developed to run end to end tests in Kubernetes clusters.";
     homepage = "https://github.com/kyverno/chainsaw";
-    changelog = "https://github.com/kyverno/chainsaw/releases/tag/v${version}";
+    changelog = "https://github.com/kyverno/chainsaw/releases/tag/v${finalAttrs.version}";
     license = licenses.asl20;
     mainProgram = "chainsaw";
     maintainers = with maintainers; [ Sanskarzz ];
   };
-}
+})
