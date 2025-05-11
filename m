From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fixup! cudaPackages: multiplex builder provides broken attributes rather than no attributes
Date: Sun, 11 May 2025 16:02:22 +0000
Message-ID: <406207.patch.19d4f53b72f8@nixpkgs.nixlore.dev>
In-Reply-To: <406207@nixpkgs.nixlore.dev>
References: <406207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406207/commits/19d4f53b72f8526f1aa27712d40fdc77f2262839
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixup! cudaPackages: simplify multiplex builder's allPackages

Signed-off-by: Connor Baker <ConnorBaker01@gmail.com>
---
 .../generic-builders/multiplex.nix            | 30 ++++++++-----------
 1 file changed, 12 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/cuda-modules/generic-builders/multiplex.nix b/pkgs/development/cuda-modules/generic-builders/multiplex.nix
index 8d5c7c1e359d..816a375e620f 100644
--- a/pkgs/development/cuda-modules/generic-builders/multiplex.nix
+++ b/pkgs/development/cuda-modules/generic-builders/multiplex.nix
@@ -52,24 +52,17 @@ let
     lib.versionAtLeast cudaMajorMinorVersion package.minCudaVersion
     && lib.versionAtLeast package.maxCudaVersion cudaMajorMinorVersion;
 
-  # Releases for our CUDA version.
-  # Collapses the releases into a single list of packages, filtering out packages for unsupported CUDA versions and
-  # augmenting those supporting the current CUDA version with the redistArch to which the package belongs.
-  # See ../modules/${pname}/releases/releases.nix
-  # allPackages :: List (Package + { redistArch: String })
-  allPackages =
-    let
-      redistArchs = lib.attrNames evaluatedModules.config.${pname}.releases;
-    in
-    lib.concatMap (
-      redistArch:
-      let
-        packages = evaluatedModules.config.${pname}.releases.${redistArch};
-      in
-      lib.concatMap (
-        package: lib.optionals (satisfiesCudaVersion package) [ ({ inherit redistArch; } // package) ]
-      ) packages
-    ) redistArchs;
+  # FIXME: do this at the module system level
+  propagatePlatforms = lib.mapAttrs (redistArch: lib.map (p: { inherit redistArch; } // p));
+
+  # Releases for all platforms and all CUDA versions.
+  allReleases = propagatePlatforms evaluatedModules.config.${pname}.releases;
+
+  # Releases for all platforms and our CUDA version.
+  allReleases' = lib.mapAttrs (_: lib.filter satisfiesCudaVersion) allReleases;
+
+  # Packages for all platforms and our CUDA versions.
+  allPackages = lib.concatLists (lib.attrValues allReleases');
 
   packageOlder = p1: p2: lib.versionOlder p1.version p2.version;
   packageSupportedPlatform = p: p.redistArch == redistArch;
@@ -109,6 +102,7 @@ let
     in
     # Sort the packages by version so the newest is first.
     # NOTE: builtins.sort requires a strict weak ordering, so we must use versionOlder rather than versionAtLeast.
+    # See https://github.com/NixOS/nixpkgs/commit/9fd753ea84e5035b357a275324e7fd7ccfb1fc77.
     lib.sort (lib.flip packageOlder) (lib.attrValues newestForEachMajorMinorVersion);
 
   extension =
