From: "ruro" <ruro.ruro@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 059/100] release-cuda: minor refactoring and comments
Date: Thu, 13 Mar 2025 03:19:45 +0000
Message-ID: <389421.patch.60da3d4ed18f@nixpkgs.nixlore.dev>
In-Reply-To: <389421@nixpkgs.nixlore.dev>
References: <389421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389421/commits/60da3d4ed18f104cd3d6b1c648085f10583ecda0
X-GitHub-Login: sandptel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/release-cuda.nix | 23 ++++++++++++++++-------
 1 file changed, 16 insertions(+), 7 deletions(-)

diff --git a/pkgs/top-level/release-cuda.nix b/pkgs/top-level/release-cuda.nix
index ee6ca16c6dd3..55796a21291d 100644
--- a/pkgs/top-level/release-cuda.nix
+++ b/pkgs/top-level/release-cuda.nix
@@ -72,11 +72,16 @@ let
     ;
 
   # Package sets to evaluate whole
-  packageSets = builtins.filter (lib.strings.hasPrefix "cudaPackages") (builtins.attrNames pkgs);
-  evalPackageSet = pset: packagePlatforms pkgs.${pset};
-
-  jobs =
-    mapTestOn {
+  # Derivations from these package sets are selected based on the value
+  # of their meta.{hydraPlatforms,platforms,badPlatforms} attributes
+  autoPackageSets = builtins.filter (lib.strings.hasPrefix "cudaPackages") (builtins.attrNames pkgs);
+  autoPackagePlatforms = lib.genAttrs autoPackageSets (pset: packagePlatforms pkgs.${pset});
+
+  # Explicitly select additional packages to also evaluate
+  # The desired platforms must be set explicitly here
+  explicitPackagePlatforms =
+    # This comment prevents nixfmt from changing the indentation level, lol
+    {
       blas = linux;
       blender = linux;
       faiss = linux;
@@ -159,7 +164,11 @@ let
         vidstab = linux;
         vllm = linux;
       };
-    }
-    // mapTestOn (lib.genAttrs packageSets evalPackageSet);
+    };
+
+  # Explicitly specified platforms take precedence over the platforms
+  # automatically inferred in autoPackagePlatforms
+  allPackagePlatforms = lib.recursiveUpdate autoPackagePlatforms explicitPackagePlatforms;
+  jobs = mapTestOn allPackagePlatforms;
 in
 jobs
