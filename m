From: "ruro" <ruro.ruro@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] release-cuda: minor refactoring and comments
Date: Thu, 06 Feb 2025 06:37:39 +0000
Message-ID: <379768.patch.eeaac3711eed@nixpkgs.nixlore.dev>
In-Reply-To: <379768@nixpkgs.nixlore.dev>
References: <379768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379768/commits/eeaac3711eed9f86ae85321572f28f56460aed1d
X-GitHub-Login: ruro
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
