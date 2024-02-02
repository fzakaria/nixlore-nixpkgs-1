From: "Hugh O'Brien" <github@hughobrien.ie>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] google-cloud-sdk: Include oft-required auth plugin by default
Date: Fri, 02 Feb 2024 18:24:08 +0000
Message-ID: <285863.patch.07d1df4ed11d@nixpkgs.nixlore.dev>
In-Reply-To: <285863@nixpkgs.nixlore.dev>
References: <285863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285863/commits/07d1df4ed11d0b3530f5728c4302c7e078eb9227
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/google-cloud-sdk/withExtraComponents.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/admin/google-cloud-sdk/withExtraComponents.nix b/pkgs/tools/admin/google-cloud-sdk/withExtraComponents.nix
index b65b5700c607..3863c517922f 100644
--- a/pkgs/tools/admin/google-cloud-sdk/withExtraComponents.nix
+++ b/pkgs/tools/admin/google-cloud-sdk/withExtraComponents.nix
@@ -16,7 +16,8 @@ let
     (drvs: lib.unique (drvs ++ (builtins.concatMap (drv: drv.dependencies) drvs)));
 
   # Components to install by default
-  defaultComponents = with components; [ alpha beta ];
+  # auth plugin often required as per https://cloud.google.com/blog/products/containers-kubernetes/kubectl-auth-changes-in-gke
+  defaultComponents = with components; [ alpha beta gke-gcloud-auth-plugin ];
 
   comps = [ google-cloud-sdk ] ++ filterPreInstalled (findDepsRecursive (defaultComponents ++ comps_));
 in
