From: "haidyi" <haidyi@cs.unc.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kube-controller-manager default port changed to 10257
Date: Mon, 10 Feb 2025 04:04:40 +0000
Message-ID: <380811.patch.dfdc8156dad6@nixpkgs.nixlore.dev>
In-Reply-To: <380811@nixpkgs.nixlore.dev>
References: <380811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380811/commits/dfdc8156dad65f82e24b029c890e78d5431ed08b
X-GitHub-Login: HaidYi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/cluster/kubernetes/controller-manager.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/cluster/kubernetes/controller-manager.nix b/nixos/modules/services/cluster/kubernetes/controller-manager.nix
index 788749cd4330..ecc9d8220b3e 100644
--- a/nixos/modules/services/cluster/kubernetes/controller-manager.nix
+++ b/nixos/modules/services/cluster/kubernetes/controller-manager.nix
@@ -76,8 +76,8 @@ in
 
     securePort = lib.mkOption {
       description = "Kubernetes controller manager secure listening port.";
-      default = 10252;
-      type = int;
+      default = 10257;
+      type = port;
     };
 
     serviceAccountKeyFile = lib.mkOption {
