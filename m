From: "Morgan Helton" <mhelton@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] kubectl-gadget: add version test
Date: Mon, 02 Sep 2024 17:27:32 +0000
Message-ID: <339064.patch.7a41a8c71d46@nixpkgs.nixlore.dev>
In-Reply-To: <339064@nixpkgs.nixlore.dev>
References: <339064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339064/commits/7a41a8c71d466c3b1091da22aa6fb383194f24e3
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kubectl-gadget/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ku/kubectl-gadget/package.nix b/pkgs/by-name/ku/kubectl-gadget/package.nix
index a72836b29dfe..5126591d7960 100644
--- a/pkgs/by-name/ku/kubectl-gadget/package.nix
+++ b/pkgs/by-name/ku/kubectl-gadget/package.nix
@@ -1,4 +1,4 @@
-{ lib, buildGoModule, fetchFromGitHub }:
+{ lib, buildGoModule, fetchFromGitHub, kubectl-gadget, testers }:
 
 buildGoModule rec {
   pname = "kubectl-gadget";
@@ -28,6 +28,12 @@ buildGoModule rec {
 
   subPackages = [ "cmd/kubectl-gadget" ];
 
+  passthru.tests.version = testers.testVersion {
+    package = kubectl-gadget;
+    command = "kubectl-gadget version || true"; # mask non-zero return code if no kubeconfig present
+    version = "v${version}";
+  };
+
   meta = with lib; {
     description = "Collection of gadgets for troubleshooting Kubernetes applications using eBPF";
     mainProgram = "kubectl-gadget";
