From: =?utf-8?q?Christina_S=C3=B8rensen?= <christina@cafkafk.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubernetes: 1.30.2 -> 1.31.0
Date: Tue, 13 Aug 2024 15:31:41 +0000
Message-ID: <334417.patch.31321be124c9@nixpkgs.nixlore.dev>
In-Reply-To: <334417@nixpkgs.nixlore.dev>
References: <334417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334417/commits/31321be124c9c3889b5b5f0f80fd6825e60c8d2d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates feature gate tests to feature gates introduces in 1.31, assuming
they'll be around for a while.
---
 nixos/tests/kubernetes/base.nix                             | 2 +-
 pkgs/applications/networking/cluster/kubernetes/default.nix | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/tests/kubernetes/base.nix b/nixos/tests/kubernetes/base.nix
index c75610723ea4..870142017a31 100644
--- a/nixos/tests/kubernetes/base.nix
+++ b/nixos/tests/kubernetes/base.nix
@@ -62,7 +62,7 @@ let
                 # NOTE: what featureGates are useful for testing might change in
                 # the future, see link below to find new ones
                 # https://kubernetes.io/docs/reference/command-line-tools-reference/feature-gates/
-                featureGates = {CPUManager = true; AppArmor= false;};
+                featureGates = {AnonymousAuthConfigurableEndpoints = true; ConsistentListFromCache = false;};
                 masterAddress = "${masterName}.${config.networking.domain}";
               };
             }
diff --git a/pkgs/applications/networking/cluster/kubernetes/default.nix b/pkgs/applications/networking/cluster/kubernetes/default.nix
index 08823ff29b0b..8fbeda219ad6 100644
--- a/pkgs/applications/networking/cluster/kubernetes/default.nix
+++ b/pkgs/applications/networking/cluster/kubernetes/default.nix
@@ -20,13 +20,13 @@
 
 buildGoModule rec {
   pname = "kubernetes";
-  version = "1.30.2";
+  version = "1.31.0";
 
   src = fetchFromGitHub {
     owner = "kubernetes";
     repo = "kubernetes";
     rev = "v${version}";
-    hash = "sha256-cxWltHCwb01QsIRSieXwYtImrSfvJLBhN3VIJkxOzX8=";
+    hash = "sha256-Oy638nIuz2xWVvMGWHUeI4T7eycXIfT+XHp0U7h8G9w=";
   };
 
   vendorHash = null;
