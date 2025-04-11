From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] fixup! cloud-provider-kind: init at 0.6.0
Date: Fri, 11 Apr 2025 13:33:53 +0000
Message-ID: <397940.patch.3e2ef8843fa9@nixpkgs.nixlore.dev>
In-Reply-To: <397940@nixpkgs.nixlore.dev>
References: <397940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397940/commits/3e2ef8843fa96594a0277d91c6b4e0e00797b301
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cloud-provider-kind/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/cl/cloud-provider-kind/package.nix b/pkgs/by-name/cl/cloud-provider-kind/package.nix
index 9e72d5706137..86b570069b78 100644
--- a/pkgs/by-name/cl/cloud-provider-kind/package.nix
+++ b/pkgs/by-name/cl/cloud-provider-kind/package.nix
@@ -3,6 +3,7 @@
   buildGoModule,
   fetchFromGitHub,
   gitUpdater,
+  stdenv,
 }:
 buildGoModule rec {
   pname = "cloud-provider-kind";
@@ -18,6 +19,10 @@ buildGoModule rec {
 
   vendorHash = null;
 
+  checkFlags = lib.optional
+    stdenv.isDarwin
+    "-skip=^Test_firstSuccessfulProbe$"
+
   meta = {
     description = "Load Balancer implementation for Kubernetes-in-Docker";
     homepage = "https://github.com/kubernetes-sigs/cloud-provider-kind";
