From: "Moritz Sanft" <58110325+msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] mergeKernelConfigs: init
Date: Wed, 07 May 2025 07:42:08 +0000
Message-ID: <404864.patch.4850c580ab5b@nixpkgs.nixlore.dev>
In-Reply-To: <404864@nixpkgs.nixlore.dev>
References: <404864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404864/commits/4850c580ab5b785edc1cfe807912529a7996fde4
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds a generic builder for merging multiple kernel configurations.
---
 pkgs/top-level/all-packages.nix  |  7 ++++-
 pkgs/top-level/linux-kernels.nix | 44 +++++++++++++++++++++++++++-----
 2 files changed, 43 insertions(+), 8 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 62f28949d719..954e4bac1117 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10480,7 +10480,12 @@ with pkgs;
 
   linuxKernel = recurseIntoAttrs (callPackage ./linux-kernels.nix { });
 
-  inherit (linuxKernel) buildLinux linuxConfig kernelPatches;
+  inherit (linuxKernel)
+    buildLinux
+    linuxConfig
+    mergeKernelConfigs
+    kernelPatches
+    ;
 
   linuxPackagesFor = linuxKernel.packagesFor;
 
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index 92e7265ed62b..9a4693defaee 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -842,6 +842,19 @@ in
       })
     );
 
+  # Returns the per-version dependencies for building kernel configs
+  configDepsFor =
+    version:
+    [ buildPackages.stdenv.cc ]
+    ++ lib.optionals (lib.versionAtLeast version "4.16") [
+      buildPackages.bison
+      buildPackages.flex
+    ]
+    ++ lib.optionals (lib.versionAtLeast version "5.18") [
+      # See https://cateee.net/lkddb/web-lkddb/PAHOLE_VERSION.html
+      buildPackages.pahole
+    ];
+
   # Derive one of the default .config files
   linuxConfig =
     {
@@ -853,13 +866,7 @@ in
     }:
     stdenvNoCC.mkDerivation {
       inherit name src;
-      depsBuildBuild = [
-        buildPackages.stdenv.cc
-      ]
-      ++ lib.optionals (lib.versionAtLeast version "4.16") [
-        buildPackages.bison
-        buildPackages.flex
-      ];
+      depsBuildBuild = configDepsFor version;
       patches = map (p: p.patch) kernelPatches; # Patches may include new configs.
       postPatch = ''
         patchShebangs scripts/
@@ -876,5 +883,28 @@ in
       '';
     };
 
+  # Merge multiple kernel configs
+  mergeKernelConfigs =
+    {
+      src,
+      configs,
+
+      name ? "merged.config",
+      version ? (builtins.parseDrvName src.name).version,
+    }:
+    stdenvNoCC.mkDerivation {
+      inherit name src;
+      depsBuildBuild = configDepsFor version;
+      postPatch = ''
+        patchShebangs scripts/
+      '';
+      buildPhase = ''
+        ./scripts/kconfig/merge_config.sh ${lib.concatStringsSep " " configs}
+      '';
+      installPhase = ''
+        cp .config $out
+      '';
+    };
+
   buildLinux = callPackage ../os-specific/linux/kernel/generic.nix { };
 }
