From: "SomeoneSerge" <else@someonex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] tests.cuda.db: init
Date: Tue, 13 May 2025 12:01:44 +0000
Message-ID: <406740.patch.2a2c3d2a9752@nixpkgs.nixlore.dev>
In-Reply-To: <406740@nixpkgs.nixlore.dev>
References: <406740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406740/commits/2a2c3d2a97520ca9f936c81e96073cdf7f132534
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds `tests.cuda.db`, `tests.cuda.db.html`, and `_cuda.db`.

The commit obtained certain mass moves after rebasing on #406531.

The original motivation behind using evalModules in cudaPackages
was to ensure that the Data used to generate the package set
can be evaluated (& inspected) in its entirety. This focus was lost in
implementation

Various stylistic and design choices:

- Use of all-singular names.
- Predominantly column-oriented layout (structure of arrays rather than array
  of structures); exceptions have to do with rebasings and
  compatibility.
- Column validation: tried domains assertions vs. submodule with dynamic
  option sets; chose the former to get the more concise <name>
  placeholders in the nixosOptionsDoc output.
- Between Maybe T and Option<T> ended up choosing the former (consistent
  with Connor's code).
- Instead of AttrSet and attrsOf, chose to use infix notation
  (`String ⇒ T) with the bold arrow hinting at a "memoized" map (cf.
  dex-lang).

Performance considerations:
- Adding FOD info to the schema originally contributed extra 1.5s to
  evaluation time because of `imports` (`mkMerge`) abuse: `json.nix`
  generates many small definitions, most of which are redundant are are
  retained in `options.<path>.definitions`.
- In the worst case, at the time of writing, unoptimized `json.nix`
  results in 4s evaluation time when used with the full set of
  manifests, including the new backported manifests which doubles the
  number of FODs and versions compared to Nixpkgs.
- For this reason we do not directly use `json.nix` in Nixpkgs, but we
  export and check in the output of `evalModules` (cf. _rawManifests in
  the next PRs), bringing down the evaluation time to hundreds of
  miliseconds. It's obviously desirable to optimize this further, but at
  least this doesn't make things worse.

On checking-in vendored content.
The output of evalModules is only smaller (measured in lines of code)
than the total size of upstream manifests. Most of the reduction comes
from deduplicating the "feature manifests".
---
 .../cuda-modules/_cuda/db/bootstrap/cuda.nix  |  38 --
 .../_cuda/db/bootstrap/default.nix            |  22 +-
 .../_cuda/db/bootstrap/redist.nix             |  56 --
 .../_cuda/db/bootstrap/static.nix             |  92 +++
 .../cuda-modules/_cuda/db/columnar.nix        |  91 +++
 .../cuda-modules/_cuda/db/default.nix         | 132 ++--
 .../_cuda/db/ingest_releases_file.nix         |  90 +++
 .../cuda-modules/_cuda/db/json.nix            | 301 +++++++++
 .../cuda-modules/_cuda/db/nixpkgs_paths.nix   |   5 +
 .../cuda-modules/_cuda/db/schema.nix          | 606 ++++++++++++++++++
 .../cuda-modules/_cuda/default.nix            |   9 +-
 .../cuda-modules/_cuda/lib/cuda.nix           |   1 +
 .../development/cuda-modules/_cuda/lib/db.nix | 200 ++++++
 .../cuda-modules/_cuda/lib/default.nix        |  12 +-
 .../cuda-modules/_cuda/lib/flags.nix          | 141 ++++
 .../cuda-modules/_cuda/lib/redist.nix         |   2 +-
 .../cuda-modules/_cuda/lib/versions.nix       |  71 +-
 .../cudatoolkit/redist-wrapper.nix            |   2 +-
 .../generic-builders/manifest.nix             |  27 +-
 .../modules/generic/manifests/default.nix     |  19 +-
 .../generic/manifests/feature/manifest.nix    |  18 +-
 .../generic/manifests/feature/package.nix     |  10 -
 .../generic/manifests/feature/release.nix     |  10 -
 .../generic/manifests/redistrib/manifest.nix  |  15 +-
 .../generic/manifests/redistrib/package.nix   |   7 +-
 .../generic/manifests/redistrib/release.nix   |  51 +-
 pkgs/test/cuda/default.nix                    |  38 ++
 27 files changed, 1793 insertions(+), 273 deletions(-)
 delete mode 100644 pkgs/development/cuda-modules/_cuda/db/bootstrap/redist.nix
 create mode 100644 pkgs/development/cuda-modules/_cuda/db/bootstrap/static.nix
 create mode 100644 pkgs/development/cuda-modules/_cuda/db/columnar.nix
 create mode 100644 pkgs/development/cuda-modules/_cuda/db/ingest_releases_file.nix
 create mode 100644 pkgs/development/cuda-modules/_cuda/db/json.nix
 create mode 100644 pkgs/development/cuda-modules/_cuda/db/nixpkgs_paths.nix
 create mode 100644 pkgs/development/cuda-modules/_cuda/db/schema.nix
 create mode 100644 pkgs/development/cuda-modules/_cuda/lib/db.nix
 create mode 100644 pkgs/development/cuda-modules/_cuda/lib/flags.nix
 delete mode 100644 pkgs/development/cuda-modules/modules/generic/manifests/feature/package.nix
 delete mode 100644 pkgs/development/cuda-modules/modules/generic/manifests/feature/release.nix

diff --git a/pkgs/development/cuda-modules/_cuda/db/bootstrap/cuda.nix b/pkgs/development/cuda-modules/_cuda/db/bootstrap/cuda.nix
index e852bc85b639..ca5d5ff4d2e7 100644
--- a/pkgs/development/cuda-modules/_cuda/db/bootstrap/cuda.nix
+++ b/pkgs/development/cuda-modules/_cuda/db/bootstrap/cuda.nix
@@ -33,44 +33,6 @@
         , dontDefaultAfterCudaMajorMinorVersion :: Null | MajorMinorVersion
         }
     ```
-
-    `archName`
-
-    : The name of the microarchitecture
-
-    `cudaCapability`
-
-    : The CUDA capability
-
-    `isJetson`
-
-    : Whether this capability is part of NVIDIA's line of Jetson embedded computers. This field is notable
-      because it tells us what architecture to build for (as Jetson devices are aarch64).
-      More on Jetson devices here: https://www.nvidia.com/en-us/autonomous-machines/embedded-systems/
-      NOTE: These architectures are only built upon request.
-
-    `isArchitectureSpecific`
-
-    : Whether this capability is an architecture-specific feature set.
-      NOTE: These architectures are only built upon request.
-
-    `isFamilySpecific`
-
-    : Whether this capability is a family-specific feature set.
-      NOTE: These architectures are only built upon request.
-
-    `minCudaMajorMinorVersion`
-
-    : The minimum (inclusive) CUDA version that supports this capability.
-
-    `maxCudaMajorMinorVersion`
-
-    : The maximum (exclusive) CUDA version that supports this capability.
-      `null` means there is no maximum.
-
-    `dontDefaultAfterCudaMajorMinorVersion`
-
-    : The CUDA version after which to exclude this capability from the list of default capabilities we build.
   */
   cudaCapabilityToInfo =
     lib.mapAttrs
diff --git a/pkgs/development/cuda-modules/_cuda/db/bootstrap/default.nix b/pkgs/development/cuda-modules/_cuda/db/bootstrap/default.nix
index 8cfea1406934..9fc3116e58ea 100644
--- a/pkgs/development/cuda-modules/_cuda/db/bootstrap/default.nix
+++ b/pkgs/development/cuda-modules/_cuda/db/bootstrap/default.nix
@@ -1,5 +1,7 @@
 { lib }:
-{
+
+import ./static.nix
+// {
   # See ./cuda.nix for documentation.
   inherit (import ./cuda.nix { inherit lib; })
     cudaCapabilityToInfo
@@ -9,22 +11,4 @@
   inherit (import ./nvcc.nix)
     nvccCompatibilities
     ;
-
-  # See ./redist.nix for documentation.
-  inherit (import ./redist.nix)
-    redistNames
-    redistSystems
-    redistUrlPrefix
-    ;
-
-  /**
-    The path to the CUDA packages root directory, for use with `callPackage` to create new package sets.
-
-    # Type
-
-    ```
-    cudaPackagesPath :: Path
-    ```
-  */
-  cudaPackagesPath = ./../../..;
 }
diff --git a/pkgs/development/cuda-modules/_cuda/db/bootstrap/redist.nix b/pkgs/development/cuda-modules/_cuda/db/bootstrap/redist.nix
deleted file mode 100644
index 52e91f81c35c..000000000000
--- a/pkgs/development/cuda-modules/_cuda/db/bootstrap/redist.nix
+++ /dev/null
@@ -1,56 +0,0 @@
-{
-  /**
-    A list of redistributable names to use in creation of the `redistName` option type.
-
-    # Type
-
-    ```
-    redistNames :: [String]
-    ```
-  */
-  redistNames = [
-    "cublasmp"
-    "cuda"
-    "cudnn"
-    "cudss"
-    "cuquantum"
-    "cusolvermp"
-    "cusparselt"
-    "cutensor"
-    "nppplus"
-    "nvcomp"
-    # "nvidia-driver",  # NOTE: Some of the earlier manifests don't follow our scheme.
-    "nvjpeg2000"
-    "nvpl"
-    "nvtiff"
-    "tensorrt" # NOTE: not truly a redist; uses different naming convention
-  ];
-
-  /**
-    A list of redistributable systems to use in creation of the `redistSystem` option type.
-
-    # Type
-
-    ```
-    redistSystems :: [String]
-    ```
-  */
-  redistSystems = [
-    "linux-aarch64"
-    "linux-all" # Taken to mean all other linux systems
-    "linux-sbsa"
-    "linux-x86_64"
-    "source" # Source-agnostic platform
-  ];
-
-  /**
-    The prefix of the URL for redistributable files.
-
-    # Type
-
-    ```
-    redistUrlPrefix :: String
-    ```
-  */
-  redistUrlPrefix = "https://developer.download.nvidia.com/compute";
-}
diff --git a/pkgs/development/cuda-modules/_cuda/db/bootstrap/static.nix b/pkgs/development/cuda-modules/_cuda/db/bootstrap/static.nix
new file mode 100644
index 000000000000..357ef63cc85b
--- /dev/null
+++ b/pkgs/development/cuda-modules/_cuda/db/bootstrap/static.nix
@@ -0,0 +1,92 @@
+let
+  lib = import libPath;
+  columnar = import ../columnar.nix;
+
+  inherit (import ../nixpkgs_paths.nix) libPath;
+
+  inherit (columnar) unit listToSetOfStr;
+in
+{
+  license =
+    let
+      redist = lib.licenses.nvidiaCudaRedist;
+      legacy = lib.licenses.nvidiaCuda;
+      generic = lib.licenses.nvidiaProprietary;
+    in
+    columnar.defaults "shortName"
+      {
+        compiled = lib.licenses.unfree;
+        distribution_path = null;
+        license_path = null;
+      }
+      {
+        shortName = {
+          "CUDA Toolkit" = unit;
+          "${legacy.shortName}" = unit;
+          "${generic.shortName}" = unit;
+          "MIT" = unit;
+        };
+        compiled = {
+          "CUDA Toolkit" = redist;
+          "${legacy.shortName}" = legacy;
+          "${generic.shortName}" = generic;
+          "MIT" = lib.licenses.mit;
+        };
+        distribution_path = { };
+      };
+  system =
+    columnar.defaults "nvidia"
+      {
+        fromNvidia = { };
+        isSource = false;
+        isJetson = false;
+        jetsonCompatible = false;
+      }
+      {
+        nvidia = {
+          "source" = unit;
+          "linux-all" = unit;
+          "linux-aarch64" = unit;
+          "linux-sbsa" = unit;
+          "linux-ppc64le" = unit;
+          "linux-x86_64" = unit;
+          "windows-x86_64" = unit;
+        };
+        fromNvidia = {
+          "source" = listToSetOfStr lib.platforms.all;
+          "linux-aarch64"."aarch64-linux" = unit;
+          "linux-ppc64le"."powerpc64le-linux" = unit;
+          "linux-all" = listToSetOfStr lib.platforms.linux;
+          "linux-sbsa"."aarch64-linux" = unit;
+          "linux-x86_64"."x86_64-linux" = unit;
+          "windows-x86_64" = {
+            "x86_64-windows" = unit;
+            "x86_64-cygwin" = unit;
+          };
+        };
+        isSource = {
+          "source" = true;
+        };
+        isJetson = {
+          "linux-aarch64" = true;
+        };
+        jetsonCompatible = {
+          "source" = true;
+          "linux-aarch64" = true;
+        };
+      };
+  package = {
+    # Compensate for missing manifests
+    pname.tensorrt = unit;
+    name.tensorrt = "TensorRT";
+    license.tensorrt = lib.licenses.nvidiaProprietary.shortName;
+  };
+  output = {
+    out = unit;
+    dev = unit;
+    lib = unit;
+    bin = unit;
+    static = unit;
+    doc = unit;
+  };
+}
diff --git a/pkgs/development/cuda-modules/_cuda/db/columnar.nix b/pkgs/development/cuda-modules/_cuda/db/columnar.nix
new file mode 100644
index 000000000000..8c8fd79c3f04
--- /dev/null
+++ b/pkgs/development/cuda-modules/_cuda/db/columnar.nix
@@ -0,0 +1,91 @@
+let
+  lib = import libPath;
+  inherit (import ./nixpkgs_paths.nix) libPath;
+  inherit (lib.types) attrsOf enum;
+in
+rec {
+  unit = true;
+  Unit = enum [ unit ];
+  SetOfStr = attrsOf Unit;
+  listToSetOfStr = lib.flip lib.genAttrs (lib.const unit);
+
+  # ∷ attrsOf Unit ⇒ Type ⇒ MkOptionArgs ⇒ Option
+  #
+  # The first argument is kept for compatibility with the original intent of
+  # introducing assertions at declaration site.
+  mkColumnOption =
+    _index: rowType: optionArgsCol:
+    lib.mkOption (
+      optionArgsCol
+      // {
+        type = attrsOf rowType;
+      }
+    );
+
+  # ∷ ColumnName ⇒ (AttrsOf Any) ⇒ (AttrsOf Column) ⇒ (AttrsOf Column)
+  defaults =
+    indexColumn: columnDefaults: columns:
+    let
+      rowNames = builtins.attrNames columns.${indexColumn};
+      colNames = builtins.attrNames (columnDefaults // columns);
+    in
+    columns
+    // lib.listToAttrs (
+      lib.concatMap (
+        columnName:
+        let
+          default = columnDefaults.${columnName};
+          column = columns.${columnName} or { };
+        in
+        lib.optional (columnName != indexColumn) {
+          name = columnName;
+          value = lib.genAttrs rowNames (n: column.${n} or default);
+        }
+      ) colNames
+    );
+
+  symmDiff = left: right: {
+    onlyLeft = lib.filterAttrs (name: _: !(lib.hasAttr name right)) left;
+    onlyRight = lib.filterAttrs (name: _: !(lib.hasAttr name left)) right;
+  };
+
+  assertSubset =
+    indexName: index: columnName: column:
+    let
+      sd = symmDiff index column;
+      undeclaredMsg = lib.concatStringsSep ", " (lib.attrNames sd.onlyRight);
+    in
+    [
+      {
+        message = "${columnName} defines undeclared rows (index: ${indexName}): ${undeclaredMsg}";
+        assertion = lib.all (lib.flip builtins.elem (builtins.attrNames index)) (builtins.attrNames column);
+      }
+    ];
+
+  assertComplete =
+    indexName: index: columnName: column:
+    let
+      sd = symmDiff index column;
+      anyMissing = sd.onlyLeft != { };
+      anyUndeclared = sd.onlyRight != { };
+      missingMsg = "is missing rows ${lib.concatStringsSep ", " (lib.attrNames sd.onlyLeft)}";
+      undeclaredMsg = "defines undeclared rows ${lib.concatStringsSep ", " (lib.attrNames sd.onlyRight)}";
+      errors = lib.concatStringsSep ", and" (
+        lib.optionals anyMissing [ missingMsg ] ++ lib.optionals anyUndeclared [ undeclaredMsg ]
+      );
+    in
+    [
+      {
+        message = "`${columnName}' doesn't match the index `${indexName}': ${errors}";
+        assertion = !anyMissing && !anyUndeclared;
+      }
+    ];
+  assertCompleteTable =
+    indexName: columns:
+    lib.concatMap (
+      name:
+      lib.optionals (name != indexName) (
+        assertComplete indexName columns.${indexName} name columns.${name}
+      )
+    ) (lib.attrNames columns);
+}
diff --git a/pkgs/development/cuda-modules/_cuda/db/default.nix b/pkgs/development/cuda-modules/_cuda/db/default.nix
index e6d404102aab..bf5f707e55ef 100644
--- a/pkgs/development/cuda-modules/_cuda/db/default.nix
+++ b/pkgs/development/cuda-modules/_cuda/db/default.nix
@@ -1,65 +1,75 @@
-{
-  lib,
-  bootstrapData,
-  db,
-}:
-
-bootstrapData
-// {
-  /**
-    All CUDA capabilities, sorted by version.
-
-    NOTE: Since the capabilities are sorted by version and architecture/family-specific features are
-    appended to the minor version component, the sorted list groups capabilities by baseline feature
-    set.
-
-    # Type
-
-    ```
-    allSortedCudaCapabilities :: [CudaCapability]
-    ```
+let
+  lib = import (nixpkgsPath + "/lib");
+  inherit (lib) evalModules;
 
-    # Example
+  inherit (import ./nixpkgs_paths.nix)
+    cudaPackagesPath
+    nixpkgsPath
+    ;
 
-    ```
-    allSortedCudaCapabilities = [
-      "5.0"
-      "5.2"
-      "6.0"
-      "6.1"
-      "7.0"
-      "7.2"
-      "7.5"
-      "8.0"
-      "8.6"
-      "8.7"
-      "8.9"
-      "9.0"
-      "9.0a"
-      "10.0"
-      "10.0a"
-      "10.0f"
-      "10.1"
-      "10.1a"
-      "10.1f"
-      "10.3"
-      "10.3a"
-      "10.3f"
+  # NOTE: move to cudaLib
+  intreeManifests =
+    let
+      root = cudaPackagesPath;
+    in
+    lib.concatMap (
+      name:
+      let
+        manifestsDir = root + "/${name}/manifests";
+        children = lib.attrsToList (builtins.readDir manifestsDir);
+        isManifest = { name, value }: value == "regular" && lib.hasSuffix ".json" name;
+        entToPath = { name, ... }: manifestsDir + "/${name}";
+        manifests = map entToPath (builtins.filter isManifest children);
+      in
+      lib.optionals (lib.pathIsDirectory manifestsDir) manifests
+    ) (builtins.attrNames (builtins.readDir root));
+  jsonToModule = import ./json.nix { inherit lib; };
+  ingestTensorrt = import ./ingest_releases_file.nix {
+    inherit lib;
+    baseUrlAttr = "trt_base_url";
+  };
+  ingestLegacyCudnn = import ./ingest_releases_file.nix {
+    inherit lib;
+    baseUrlAttr = "base_url";
+  };
+  releaseFileModules =
+    [
+      (ingestTensorrt (cudaPackagesPath + "/tensorrt/releases.nix"))
+    ]
+    ++ [
+      (ingestLegacyCudnn (cudaPackagesPath + "/cudnn/releases.nix"))
     ];
-    ```
-  */
-  allSortedCudaCapabilities = lib.sort lib.versionOlder (lib.attrNames db.cudaCapabilityToInfo);
-
-  /**
-    Mapping of CUDA micro-architecture name to capabilities belonging to that micro-architecture.
-
-    # Type
-
-    ```
-    cudaArchNameToCapabilities :: AttrSet NonEmptyStr (NonEmptyListOf CudaCapability)
-    ```
-  */
-  cudaArchNameToCapabilities = lib.groupBy (
-    cudaCapability: db.cudaCapabilityToInfo.${cudaCapability}.archName
-  ) db.allSortedCudaCapabilities;
+  modulesPath = nixpkgsPath;
+in
+{
+  manifests ? intreeManifests, # :: List Path
+  extraModules ? [ ],
+  _includeReleaseFiles ? true,
+}:
+let
+  manifestModules = builtins.map jsonToModule manifests;
+  evaluated =
+    evalModules {
+      specialArgs = { inherit modulesPath; };
+      modules =
+        extraModules
+        ++ manifestModules
+        ++ lib.optionals _includeReleaseFiles releaseFileModules
+        ++ [
+          ./schema.nix
+        ];
+    }
+    // {
+      inherit intreeManifests;
+    };
+  errors = builtins.concatMap (
+    { assertion, message }: lib.optionals (!assertion) [ message ]
+  ) evaluated.config.assertions;
+  error = if errors == [ ] then null else lib.concatStringsSep "\n" errors;
+in
+evaluated
+// {
+  validConfig =
+    assert lib.assertMsg (errors == [ ]) error;
+    evaluated.config;
 }
diff --git a/pkgs/development/cuda-modules/_cuda/db/ingest_releases_file.nix b/pkgs/development/cuda-modules/_cuda/db/ingest_releases_file.nix
new file mode 100644
index 000000000000..af535fc3bcad
--- /dev/null
+++ b/pkgs/development/cuda-modules/_cuda/db/ingest_releases_file.nix
@@ -0,0 +1,90 @@
+# NOTE: belongs in cudaLib
+# NOTE: cf. tensorrt/releases.nix for a sample input
+# NOTE: included in db/default.nix
+let
+  inherit (import ./nixpkgs_paths.nix) libPath;
+  inherit (import ./columnar.nix)
+    unit
+    ;
+in
+
+{
+  lib ? import libPath,
+  baseUrlAttr,
+}:
+
+arg:
+
+let
+  attrs = if builtins.isPath arg then import arg else arg;
+in
+
+assert lib.isAttrs attrs;
+assert lib.all (child: child ? releases) (lib.attrValues attrs);
+
+{ config, ... }:
+
+rec {
+  package = {
+    pname = lib.mapAttrs (pname: _: unit) attrs;
+    name = lib.mapAttrs (pname: _: lib.mkDefault pname) attrs;
+    systemsNv = lib.mapAttrs (pname: { releases }: lib.mapAttrs (_: _: unit) releases) attrs;
+  };
+  release.product = lib.mapAttrs (pname: _: unit) attrs;
+  system = {
+    nvidia = lib.concatMapAttrs (_: lib.id) package.systemsNv;
+  };
+  _file = if builtins.isPath arg then arg else ./ingest_releases_file.nix;
+  imports = lib.flatten (
+    lib.mapAttrsToList (
+      pname:
+      { releases }:
+      lib.concatMap (
+        nameValue:
+        let
+          systemNv = nameValue.name;
+          packages = nameValue.value;
+        in
+        builtins.map (p: {
+          package.version.${pname}.${p.version}.${p.hash} = unit;
+          release.package.${pname}.${p.version}.${pname} = p.version;
+          archive.sha256.${p.hash} = {
+            inherit systemNv;
+            url =
+              p.url or "${
+                lib.replaceStrings
+                  [ "{version}" "{versionTriple}" ]
+                  [ p.version (lib.concatStringsSep "." (lib.take 3 (lib.splitVersion p.version))) ]
+                  config.${baseUrlAttr}
+              }${p.filename}";
+            extraConstraints =
+              let
+                nextVersion =
+                  version:
+                  let
+                    ints = map lib.toInt (lib.splitVersion version);
+                    intsNext = lib.take (lib.length ints - 1) ints ++ [ (lib.last ints + 1) ];
+                  in
+                  lib.concatMapStringsSep "." toString intsNext;
+              in
+              {
+                "cuda" =
+                  lib.optionalAttrs (p.maxCudaVersion or null != null) {
+                    "<" = nextVersion p.maxCudaVersion;
+                  }
+                  // lib.optionalAttrs (p.minCudaVersion or null != null) {
+                    ">=" = p.minCudaVersion;
+                  };
+              }
+              // lib.optionalAttrs (p.cudnnVersion or null != null) {
+                "cudnn"."<" = nextVersion p.cudnnVersion;
+                "cudnn".">=" = p.cudnnVersion;
+              };
+          };
+        }) packages
+      ) (lib.attrsToList releases)
+
+    ) attrs
+
+  );
+}
diff --git a/pkgs/development/cuda-modules/_cuda/db/json.nix b/pkgs/development/cuda-modules/_cuda/db/json.nix
new file mode 100644
index 000000000000..252a2d82d3bf
--- /dev/null
+++ b/pkgs/development/cuda-modules/_cuda/db/json.nix
@@ -0,0 +1,301 @@
+let
+  inherit (import ./nixpkgs_paths.nix) libPath cudaPackagesPath;
+in
+{
+  lib ? import libPath,
+}:
+path:
+
+let
+  inherit (lib) types;
+  inherit (import ./columnar.nix)
+    unit
+    ;
+  known.systemsNv = [
+    "source"
+    "linux-aarch64"
+    "linux-all"
+    "linux-ppc64le"
+    "linux-sbsa"
+    "linux-x86_64"
+    "windows-x86_64"
+  ];
+  known.nonSystems = [
+    "_recurseForTags" # Added by our JSON-validating modules to indicate presence of `cuda_variant`
+    "cuda_variant" # Present in (newer) `cudnn` manifests
+    "license"
+    "license_path"
+    "version"
+    "name" # Package's descriptive name
+  ];
+  known.badProducts = [
+    "cudnn-v8-9-cuda-12"
+    "cudnn-v8-9-cuda-11"
+    null
+  ];
+  known.products = [
+    "cuda"
+    "cudnn"
+    "cutensor"
+  ];
+  known.toplevel = [
+    "release_date"
+    "release_label"
+    "release_product"
+  ];
+  looksLikePackage =
+    name: p:
+    !(builtins.elem name known.toplevel)
+    && builtins.isAttrs p
+    && builtins.any looksLikeSystem (builtins.attrNames p);
+  looksLikeSystem = lib.flip builtins.elem known.systemsNv;
+  licenseOf =
+    pname: perSystem:
+    lib.addErrorContext "while inferring the license of ${pname}" (
+      if perSystem.license or null != null then
+        perSystem.license
+      else if productName == "cuda" then
+        lib.licenses.nvidiaCudaRedist.shortName
+      else if productName != null then
+        productName
+      else
+        null
+    );
+  # Handle inconsistencies like "Imex" v. "Nvidia-Imex"
+  evaluated =
+    let
+      manifestDecl = cudaPackagesPath + "/modules/generic/manifests/redistrib/manifest.nix";
+      featureDecl = cudaPackagesPath + "/modules/generic/manifests/feature/manifest.nix";
+    in
+    lib.evalModules {
+      modules = [
+        (lib.importJSON path)
+        {
+          freeformType = types.submodule {
+            imports = [
+              (if lib.hasPrefix "feature_" (builtins.baseNameOf path) then featureDecl else manifestDecl)
+            ];
+          };
+          _file = ./json.nix;
+        }
+      ];
+    };
+  productName =
+    if builtins.elem raw.release_product or null known.badProducts then
+      builtins.head (
+        lib.optionals (raw.release_product or null != null)
+          # Cf. cudnn circa 8.9 (e.g. cudnn-v8-9-cuda-12)
+          (lib.splitString "-" raw.release_product)
+        ++ concatMapRaw (
+          { name, value }:
+          let
+            rawPackage = value;
+          in
+          lib.optionals (looksLikePackage name rawPackage) (
+            lib.filter (lib.flip builtins.elem known.products) ([ name ] ++ lib.splitString "_" name)
+          )
+        )
+        ++ [ null ]
+      )
+    else
+      raw.release_product;
+  releaseLabel = maybeOr (raw.release_label or null) (
+    builtins.head (
+      lib.take 1 (
+        lib.match "^.*_([0-9]{1,2}(\\.[0-9]{1,3}){1,3})\\.json$" (builtins.baseNameOf path) # Forgive me Lord
+      )
+      ++ lib.optionals (raw ? cuda_cudart) [ raw.cuda_cudart.version or null ]
+      ++ [ null ]
+    )
+  );
+  maybeDistPath = if productName == null then null else "${productName}/redist/";
+  distPath = lib.addErrorContext "while evaluating `distribution_path` of ${path}" (
+    toString maybeDistPath
+  );
+
+  raw = evaluated.config;
+  concatMapRaw = lib.flip lib.concatMap (lib.attrsToList raw);
+
+  rawPackages = lib.filterAttrs looksLikePackage raw;
+
+  fmapPackages =
+    let
+      apply = f: { name, value }: f name value;
+      fmapAttrsToList = attrs: f: lib.concatMap (apply f) (lib.attrsToList attrs);
+    in
+    f:
+    fmapAttrsToList rawPackages (
+      pname: perSystem:
+      let
+        hasTags = perSystem._recurseForTags or false; # `or false` branch for feature_*.json
+        otherAttrs = lib.filterAttrs (name: _: !(looksLikeSystem name)) perSystem;
+        # actualSystems = lib.filterAttrs (name: _: !(builtins.elem name known.nonSystems)) perSystem;
+        actualSystems = lib.removeAttrs perSystem (lib.attrNames otherAttrs);
+        result =
+          if hasTags then
+            fmapAttrsToList actualSystems (
+              systemNv: perTag:
+              lib.addErrorContext "while unpacking `${pname}.${systemNv}` as `perTag`" (
+                fmapAttrsToList perTag (
+                  tag: rawPackage:
+                  lib.addErrorContext "while parsing systemNv=${systemNv} tag=${tag} from path=${path}" (
+                    f otherAttrs pname systemNv tag rawPackage
+                  )
+                )
+              )
+            )
+          else
+            fmapAttrsToList actualSystems (systemNv: rawPackage: f otherAttrs pname systemNv null rawPackage);
+      in
+      lib.addErrorContext "while parsing pname=${pname} from path=${path}" result
+    );
+
+  mkDefaultHarder = lib.mkOverride 900;
+  mkDefaultWeaker = lib.mkOverride 1100;
+  pname = lib.mapAttrs (_: _: unit) rawPackages;
+  maybeOr = maybe: default: if maybe != null then maybe else default;
+in
+
+{ config, ... }:
+
+{
+  _file = ./json.nix;
+  config = lib.mkMerge (
+    (fmapPackages (
+      otherAttrs: pname: systemNv: _: rawPackage: [
+        {
+          package.name.${pname} = if otherAttrs ? name then otherAttrs.name else lib.mkDefault pname;
+        }
+      ]
+    ))
+    ++ (fmapPackages (
+      _: pname: systemNv: _: rawPackage:
+      lib.optionals (looksLikeSystem systemNv) [
+        {
+          package.outputs.${pname} =
+            lib.filterAttrs (_: enable: enable)
+              rawPackage.outputs or { out = true; };
+          package.systemsNv.${pname}.${systemNv} = unit;
+          system.nvidia.${systemNv} = unit;
+        }
+      ]
+    ))
+    ++ lib.optionals (releaseLabel != null) [
+      {
+        release.product.${productName} = unit;
+        release.package.${productName}.${releaseLabel} = { };
+      }
+    ]
+    ++ lib.optionals (releaseLabel != null) (
+      fmapPackages (
+        otherAttrs: pname: systemNv: tag: rawPackage:
+        lib.optionals (looksLikeSystem systemNv && otherAttrs ? version) [
+          {
+            release.package.${productName}.${releaseLabel} = {
+              ${pname} = otherAttrs.version;
+            };
+            package.version.${pname}.${otherAttrs.version}.${rawPackage.sha256} = unit;
+            archive.sha256.${rawPackage.sha256} =
+              {
+                inherit systemNv;
+                url =
+                  if lib.match ".*/redist/.*" rawPackage.relative_path != null then
+                    "${config.base_url}${rawPackage.relative_path}"
+                  else
+                    "${config.base_url}${distPath}${rawPackage.relative_path}";
+              }
+              // lib.optionalAttrs (tag != null) {
+                extraConstraints =
+                  let
+                    cudaMajorStr = builtins.head (lib.match "^cuda([0-9]{2})$" tag);
+                    cudaMajor = lib.strings.toInt cudaMajorStr;
+                  in
+                  lib.addErrorContext
+                    "while converting `tag` (`${tag}`; `json.nix` only supports tags like `cuda11`, `cuda12`, etc.) to `extraConstraints`"
+                    {
+                      cuda."<" = toString (cudaMajor + 1);
+                      cuda.">=" = cudaMajorStr;
+                    };
+              };
+          }
+        ]
+      )
+    )
+    ++ [
+      {
+        package = {
+          inherit pname;
+          license =
+            let
+              maybeLicense =
+                otherAttrs: pname: systemNv: _: rawPackage:
+                let
+                  license = licenseOf pname otherAttrs;
+                in
+                lib.optionals (license != null) [
+                  {
+                    ${pname} = license;
+                  }
+                ];
+            in
+            lib.mergeAttrsList (fmapPackages maybeLicense);
+          overrideLicenseUrl =
+            let
+              overrideUrl =
+                otherAttrs: pname: systemNv: _: _:
+                let
+                  shortName = licenseOf pname otherAttrs;
+                  defined = maybeDistPath != null && otherAttrs.license_path or null != null;
+                  proposal = "${config.base_url}${maybeDistPath}${otherAttrs.license_path}";
+                  needsOverride =
+                    assert builtins.isString shortName;
+                    proposal != config.license.compiled.${shortName}.url or null;
+                in
+                lib.optionals (defined && needsOverride) [
+                  {
+                    ${pname} = mkDefaultHarder proposal;
+                  }
+                ];
+            in
+            lib.mergeAttrsList (fmapPackages overrideUrl);
+        };
+        license =
+          let
+            shortNames = lib.concatMapAttrs (
+              pname: perSystem:
+              let
+                shortName = licenseOf pname perSystem;
+              in
+              {
+                ${shortName} = unit;
+              }
+            ) rawPackages;
+          in
+          {
+            shortName = shortNames;
+            license_path = lib.concatMapAttrs (
+              pname: perSystem:
+              let
+                shortName = licenseOf pname perSystem;
+              in
+              {
+                ${shortName} = "${pname}/LICENSE.txt";
+              }
+            ) rawPackages;
+            distribution_path = lib.mapAttrs (
+              _: _: if maybeDistPath == null then mkDefaultWeaker null else mkDefaultHarder maybeDistPath
+            ) shortNames;
+            compiled = lib.concatMapAttrs (
+              pname: perSystem:
+              let
+                shortName = licenseOf pname perSystem;
+              in
+              {
+                ${shortName}.redistributable = mkDefaultWeaker true;
+              }
+            ) rawPackages;
+          };
+      }
+    ]
+  );
+}
diff --git a/pkgs/development/cuda-modules/_cuda/db/nixpkgs_paths.nix b/pkgs/development/cuda-modules/_cuda/db/nixpkgs_paths.nix
new file mode 100644
index 000000000000..7fd260e7b4c4
--- /dev/null
+++ b/pkgs/development/cuda-modules/_cuda/db/nixpkgs_paths.nix
@@ -0,0 +1,5 @@
+rec {
+  cudaPackagesPath = ../../.;
+  nixpkgsPath = cudaPackagesPath + "/../../..";
+  libPath = nixpkgsPath + "/lib";
+}
diff --git a/pkgs/development/cuda-modules/_cuda/db/schema.nix b/pkgs/development/cuda-modules/_cuda/db/schema.nix
new file mode 100644
index 000000000000..e339c91c27ca
--- /dev/null
+++ b/pkgs/development/cuda-modules/_cuda/db/schema.nix
@@ -0,0 +1,606 @@
+{ lib, config, ... }:
+let
+  inherit (lib) mkOption types literalExpression;
+  inherit (lib.types)
+    attrsOf
+    bool
+    enum
+    listOf
+    nullOr
+    str
+    submodule
+    mkOptionType
+    ;
+
+  inherit (import ./columnar.nix)
+    unit
+    Unit
+    SetOfStr
+    mkColumnOption
+    assertSubset
+    assertCompleteTable
+    ;
+
+  bootstrapData = import ./bootstrap { inherit lib; } // {
+    _file = ./bootstrap;
+  };
+  mergeByLength =
+    getLength: loc: defs:
+    if defs == [ ] then
+      abort "This case should never happen."
+    else if lib.length defs == 1 then
+      (lib.head defs).value
+    else
+      (lib.foldl' (
+        a: b:
+        let
+          aLen = getLength a.value;
+          bLen = getLength b.value;
+        in
+        if a.value == b.value then
+          a
+        else if aLen > bLen then
+          a
+        else if bLen > aLen then
+          b
+        else
+          throw "The option `${lib.showOption loc}' has conflicting definition values of same length:${
+            lib.options.showDefs [
+              a
+              b
+            ]
+          }"
+      ) (lib.head defs) (lib.tail defs)).value;
+  StrByLength = mkOptionType {
+    name = "StrByLength";
+    description = "string (merged by choosing longest)";
+    descriptionClass = "noun";
+    check = lib.isString;
+    merge = mergeByLength lib.stringLength;
+  };
+
+  cudb = config;
+in
+{
+  options =
+    let
+      License = submodule (
+        { name, config, ... }:
+        let
+          shortName = name;
+        in
+        {
+          options = {
+            fullName = mkOption {
+              type = str;
+              default = config.shortName;
+              description = "Full (long, descriptive) name of the license";
+            };
+            shortName = mkOption {
+              type = str;
+              default = shortName;
+              description = ''
+                Short name used to identify the license
+                In `cudaPackages`, licenses from manifests are grouped by `shortName`s
+                and so no two licenses of the same `shortName` may contain conflicting definitions.
+              '';
+            };
+            free = mkOption {
+              type = bool;
+              default = false;
+              description = ''License grants the "four freedoms"'';
+            };
+            redistributable = mkOption {
+              type = bool;
+              default = true;
+              description = ''License may not be "free" but permits redistribution'';
+            };
+            deprecated = mkOption {
+              type = bool;
+              default = false;
+              description = "License definition no longer used in Nixpkgs";
+            };
+            spdxId = mkOption {
+              type = nullOr str;
+              default = null;
+              description = "Optional SPDX Identifier";
+            };
+            url = mkOption {
+              type = nullOr StrByLength;
+              default =
+                let
+                  ensureComposable = lib.mapNullable (
+                    base:
+                    assert builtins.isString base || builtins.isPath base;
+                    if lib.hasSuffix "/" base then base else "${base}/"
+                  );
+                  base_url = ensureComposable cudb.base_url;
+                  distribution_path = ensureComposable (cudb.license.distribution_path.${name} or null);
+                  license_path = cudb.license.license_path.${name} or null;
+                in
+                "${base_url}${distribution_path}${license_path}";
+              defaultText = literalExpression "${cudb.base_url}\${distribution_path}\${license_path}";
+              description = "Web service for accessing license text";
+            };
+          };
+        }
+      );
+      CapabilityInfo = submodule (
+        { name, ... }:
+        {
+          options = {
+            archName = mkOption {
+              type = types.nonEmptyStr;
+              description = ''
+                Microarchitecture family name
+              '';
+              example = "Blackwell";
+            };
+            cudaCapability = mkOption {
+              type = types.uniq types.nonEmptyStr;
+              default = name;
+              description = ''
+                A PTX feature set.
+
+                A dot-separated version string (device compute capability, [CC](https://web.archive.org/web/20250519224130/https://docs.nvidia.com/cuda/cuda-c-programming-guide/index.html#compute-capability)), followed by optional suffix "a" ("architecture"-specific) or "f" ("family"-specific), identifies a set of PTX instructions and features. By a slight abuse of terminology, Nixpkgs refers to PTX compilation targets as to "cuda capabilities", and uses the version string notation (`"10.0f"` for `"compute_100f"`).
+              '';
+              example = "10.0a";
+            };
+            isJetson = mkOption {
+              type = bool;
+              default = false;
+              description = ''
+                Marks a feature set corresponding to Jetson embedded devices.
+
+                Corresponds to the `"linux-aarch64"` system string in NVIDIA manifests, as distinguished from e.g. `"linux-sbsa"` (binaries for `aarch64-linux` hosts with external PCI-e GPUs).
+              '';
+            };
+            isArchitectureSpecific = mkOption {
+              type = bool;
+              default = lib.hasSuffix "a" name;
+              defaultText = literalExpression ''hasSuffix "a" ${name}'';
+              description = ''
+                Marks a feature set implemented by a physical architecture. "Architecture-specific" compute capabilities are neither forward- nor backward-compatible.
+              '';
+            };
+            isFamilySpecific = mkOption {
+              type = bool;
+              default = lib.hasSuffix "f" name;
+              defaultText = literalExpression ''hasSuffix "f" ${name}'';
+              description = ''
+                Marks a feature set implemented by a family of architectures, e.g. `"10.0f"` for "compute capabilities supported by and only by Blackwell Data Center GPUs".
+              '';
+            };
+            minCudaMajorMinorVersion = mkOption {
+              type = types.nonEmptyStr;
+              description = ''
+                First CUDAToolkit release featuring binaries for this compute capability.
+              '';
+            };
+            maxCudaMajorMinorVersion = mkOption {
+              type = nullOr types.nonEmptyStr;
+              description = ''
+                Last CUDAToolkit release featuring binaries for this compute capability.
+              '';
+            };
+            dontDefaultAfterCudaMajorMinorVersion = mkOption {
+              type = nullOr types.nonEmptyStr;
+              description = ''
+                CUDAToolkit version after which Nixpkgs no longer includes this capability in default targets. Used to infer defaults compatible with special products such as TensorRT.
+              '';
+            };
+          };
+        }
+      );
+    in
+    {
+      cudaCapabilityToInfo = mkOption {
+        type = attrsOf CapabilityInfo;
+        description = ''
+          `∷ CapabilityName ⇒ CapabilityInfo`
+
+          Elaborates Nixpkgs cuda capability strings.
+        '';
+        # example = bootstrapData.cudaCapabilityToInfo;
+      };
+      cudaArchNameToCapabilities =
+        let
+          computeDefault = db: allCCs: lib.groupBy (cc: db.cudaCapabilityToInfo.${cc}.archName) allCCs;
+        in
+        mkOption {
+          type = attrsOf (types.nonEmptyListOf types.nonEmptyStr);
+          description = ''
+            `∷ CudaFamilyName ⇒ List CapabilityName`
+
+            Shorthand for compilation targets corresponding to each CUDA architecture family.
+          '';
+          default = computeDefault cudb cudb.allSortedCudaCapabilities;
+          example = computeDefault bootstrapData (builtins.attrNames bootstrapData.cudaCapabilityToInfo);
+          readOnly = true;
+          internal = true;
+        };
+
+      allSortedCudaCapabilities = mkOption {
+        type = types.listOf types.nonEmptyStr;
+        description = ''
+          `∷ List CapabilityName`
+
+          Shorthand for the sorted list of cuda capability version strings
+        '';
+        default = lib.sort lib.versionOlder (lib.attrNames cudb.cudaCapabilityToInfo);
+        example = lib.sort lib.versionOlder (lib.attrNames bootstrapData.cudaCapabilityToInfo);
+        readOnly = true;
+        internal = true;
+      };
+
+      nvccCompatibilities =
+        let
+          VersionRange = submodule {
+            options = {
+              minMajorVersion = mkOption {
+                type = types.nonEmptyStr;
+                description = "Lower major release of the host compiler supported by NVCC. Not consumed by Nixpkgs in practice";
+              };
+              maxMajorVersion = mkOption {
+                type = types.nonEmptyStr;
+                description = "Highest major release of the host compiler supported by NVCC. Consumed e.g. by `cudaPackages.backendStdenv`";
+              };
+            };
+          };
+        in
+        mkOption {
+          type = attrsOf (submodule {
+            options = {
+              clang = mkOption {
+                type = VersionRange;
+                description = "Range of supported Clang compilers";
+              };
+              gcc = mkOption {
+                type = VersionRange;
+                description = "Range of supported GCC compilers";
+              };
+            };
+          });
+          description = ''
+            `∷ ProductVersion ⇒ { gcc : MajorVersionRange, clang: MajorVersionRange }`
+
+            Host compilers expected by NVCC in each CUDAToolkit release.
+          '';
+          example = lib.listToAttrs (lib.take 1 (lib.attrsToList bootstrapData.nvccCompatibilities));
+        };
+
+      release = {
+        product = mkOption {
+          type = SetOfStr;
+          default = { };
+          example = {
+            "cuda" = unit;
+            "cudnn" = unit;
+            "tensorrt" = unit;
+          };
+          description = ''
+            `∷ ProductName ⇒ ()`
+
+            Corresponds to `release_product` in NVIDIA manifests
+          '';
+        };
+
+        package = mkColumnOption cudb.product (attrsOf (attrsOf (nullOr str))) {
+          default = { };
+          description = ''
+            `∷ ProductName ⇒ ProductVersion ⇒ PName ⇒ Maybe PackageVersion`
+
+            Packages (`pname`, `version`) published in each release (`(productName, productVersion)`),
+            or, in NVIDIA manifests, `(release_product, release_label)`)
+          '';
+        };
+      };
+
+      archive.sha256 = mkOption {
+        description = "`∷ SHA256 ⇒ { URL, SystemStringNvidia, CompatibilityTag ⇒ () }`";
+        default = { };
+        type = attrsOf (submodule {
+          options = {
+            systemNv = mkOption {
+              type = enum (builtins.attrNames cudb.system.nvidia);
+              description = "`∷ SystemStringNvidia`";
+            };
+            extraConstraints = mkOption {
+              default = { };
+              description = "`∷ CompatibilityTag ⇒ ()`";
+              type = attrsOf (
+                submodule (
+                  { name, ... }:
+                  {
+                    options = {
+                      "<" = lib.mkOption {
+                        type = nullOr str;
+                        default = null;
+                        description = ''
+                          `∷ VersionString`
+
+                          Package or product ${name} must be `versionOlder version ${name}.version`.
+                        '';
+                      };
+                      ">=" = lib.mkOption {
+                        type = nullOr str;
+                        default = null;
+                        description = ''
+                          `∷ VersionString`
+
+                          Package or product ${name} must be `versionAtLeast version ${name}.version`.
+                        '';
+                      };
+                    };
+                  }
+                )
+              );
+            };
+            url = mkOption {
+              type = nullOr StrByLength;
+              description = ''
+                `∷ Maybe URI`
+
+                Service to access the archive (e.g. from a FOD)'';
+            };
+          };
+        });
+      };
+
+      package =
+        let
+          index = cudb.package.pname;
+        in
+        {
+          pname = mkOption {
+            type = SetOfStr;
+            description = ''
+              `∷ PName ⇒ ()`
+
+              PNames of known packages'';
+          };
+
+          name = mkColumnOption index (nullOr StrByLength) {
+            description = ''
+              `∷ PName ⇒ Maybe String`
+            '';
+          };
+
+          # ∷ PName ⇒ Version ⇒ Set<SHA256>
+          version = mkColumnOption cudb.package.pname (attrsOf SetOfStr) {
+            description = ''
+              `∷ PName ⇒ Version ⇒ SHA256 ⇒ ()`
+
+              For each `pname`, lists known versions of the package, with
+              references to the corresponding `archive.sha256` entries.
+            '';
+          };
+
+          # ∷ PName ⇒ Set<SystemStringNvidia>
+          systemsNv = mkColumnOption index SetOfStr {
+            example = {
+              libcublas = {
+                linux-aarch64 = unit;
+                linux-sbsa = unit;
+                linux-x86_64 = unit;
+              };
+            };
+            description = ''
+              `∷ PName ⇒ SystemStringNvidia ⇒ ()`
+
+              (NVIDIA) system strings for which package has ever been published
+            '';
+          };
+
+          # ∷ PName ⇒ LicenseShortName
+          license =
+            let
+              licenseNames = builtins.attrNames config.license.shortName;
+            in
+            mkColumnOption index
+
+              (enum licenseNames // { merge = mergeByLength lib.stringLength; })
+              { description = "`∷ PName ⇒ LicenseShortName`"; };
+
+          outputs = mkColumnOption index (attrsOf bool) {
+            description = ''
+              `∷ PName ⇒ OutputName ⇒ Bool`
+            '';
+            apply = lib.mapAttrs (pname: outputs: lib.filterAttrs (_outputName: enable: enable) outputs);
+          };
+          overrideLicenseUrl = mkColumnOption index (nullOr StrByLength) {
+            description = ''
+              `∷ PName ⇒ Maybe Url`
+
+              In `cudaPackages`, licenses are grouped by `shortName`.
+              Certain releases, e.g. `redist/cuda`, publish an independent copy
+              of the same license ("CUDA Toolkit") for multiple packages.
+              We retain URLs of these copies in `overrideLicenseUrl`.
+            '';
+          };
+        };
+
+      output = mkOption {
+        type = SetOfStr;
+        description = "Known output names";
+      };
+
+      license =
+        let
+          index = cudb.license.shortName;
+        in
+        {
+          # ∷ String ⇒ ()
+          shortName = mkOption {
+            type = attrsOf Unit;
+            description = ''
+              `∷ String ⇒ ()`
+
+              Identifies a license
+            '';
+          };
+
+          distribution_path = mkColumnOption index (nullOr StrByLength) {
+            example."CUDA Toolkit" = "cutensor/redist/";
+            description = ''
+              `∷ String ⇒ Maybe String`
+
+              Attribute from NVIDIA manifests used to form the download URL
+            '';
+          };
+
+          license_path = mkColumnOption index (nullOr StrByLength) {
+            example."CUDA Toolkit" = "cuda_cudart/LICENSE.txt";
+            description = ''
+              `∷ String ⇒ Maybe String`
+
+              Attribute from NVIDIA manifests used to form the download URL
+            '';
+          };
+
+          compiled = mkColumnOption index License {
+            description = ''
+              `∷ String ⇒ License`
+
+              Data in `lib.licenses` format, to be used directly in `meta.license`
+            '';
+          };
+        };
+
+      system =
+        let
+          index = cudb.system.nvidia;
+        in
+        {
+          # ∷ SystemStringNvidia ⇒ ()
+          nvidia = mkOption {
+            type = SetOfStr;
+            description = "`∷ SystemStringNvidia ⇒ ()`";
+          };
+          # ∷ SystemStringNvidia ⇒ System ⇒ ()
+          fromNvidia = mkColumnOption index (attrsOf Unit) {
+            description = ''
+              `∷ SystemStringNvidia ⇒ SystemStringNix ⇒ ()`
+
+
+              List of (Nixpkgs) platforms corresponding to the NVIDIA system strings
+            '';
+          };
+          isSource = mkColumnOption index bool {
+            description = ''
+              ` ∷ SystemStringNvidia ⇒ Bool`
+
+              Whether system string marks a source release
+            '';
+            example = {
+              source = true;
+              linux-sbsa = false;
+            };
+          };
+          isJetson = mkColumnOption index bool {
+            description = ''
+              `∷ SystemStringNvidia ⇒ Bool`
+
+              Whether system string marks a jetson release
+            '';
+            example = {
+              source = false;
+              linux-sbsa = false;
+              linux-aarch64 = true;
+            };
+          };
+          jetsonCompatible = mkColumnOption index bool {
+            description = ''
+              `∷ SystemStringNvidia ⇒ Bool`
+
+              Whether system string marks a release compatible with Jetson
+            '';
+            example = {
+              source = true;
+              linux-sbsa = false;
+              linux-aarch64 = true;
+            };
+          };
+        };
+
+      base_url = mkOption {
+        type = str;
+        description = "Base URL for redistributable packages";
+        default = "https://developer.download.nvidia.com/compute/";
+      };
+      trt_base_url = mkOption {
+        type = str;
+        description = "Base URL for (non-redistributable) TensorRT packages";
+        default = "https://developer.nvidia.com/downloads/compute/machine-learning/tensorrt/{versionTriple}/tars/";
+      };
+
+      assertions = mkOption {
+        type = listOf types.unspecified;
+        default = [ ];
+        description = "Assertions checked by `tests.cuda.db` when accessing `validConfig`";
+        apply = builtins.filter ({ assertion, ... }: !assertion);
+      };
+    };
+  imports = [ bootstrapData ];
+  config = {
+    license =
+      let
+        shortNames = cudb.license.shortName;
+      in
+      {
+        compiled = lib.mapAttrs (
+          shortName: _: lib.mkDefault (lib.licenses.nvidiaProprietary // { inherit shortName; })
+        ) shortNames;
+        license_path = lib.mapAttrs (_: _: lib.mkDefault null) shortNames;
+        distribution_path = lib.mapAttrs (_: _: lib.mkDefault null) shortNames;
+      };
+    package =
+      let
+        inherit (cudb.package) pname;
+      in
+      {
+        name = lib.mapAttrs (pname: _: lib.mkDefault pname) pname;
+        license = lib.mapAttrs (_: _: lib.mkDefault lib.licenses.nvidiaProprietary.shortName) pname;
+        systemsNv = lib.mapAttrs (_: _: lib.mkDefault { }) pname;
+        outputs = lib.mapAttrs (_: _: lib.mkDefault { out = true; }) pname;
+        overrideLicenseUrl = lib.mapAttrs (_: _: lib.mkDefault null) pname;
+        version = lib.mapAttrs (_: _: lib.mkDefault { }) pname;
+      };
+    system = {
+      fromNvidia = lib.mapAttrs (_: _: lib.mkDefault { }) cudb.system.nvidia;
+    };
+    assertions =
+      [
+        {
+          message = "TensorRT license can't be redistributable";
+          assertion = !cudb.license.compiled.${cudb.package.license.tensorrt}.redistributable;
+        }
+      ]
+      ++ assertCompleteTable "pname" cudb.package
+      ++ assertCompleteTable "shortName" cudb.license
+      ++ assertCompleteTable "nvidia" cudb.system
+      ++ lib.mapAttrsToList (pname: outputs: {
+        message = "package.output.${pname} must have at least one output enabled";
+        assertion = builtins.any lib.id (builtins.attrValues outputs);
+      }) cudb.package.outputs
+      ++ lib.flatten (
+        lib.mapAttrsToList (
+          product: releasePackages:
+          lib.mapAttrsToList (
+            productVersion: pnameVersions:
+            assertSubset "package.pname" cudb.package.pname "release.${product}" pnameVersions
+            ++ [
+              {
+                message = ''release."${product}"."${productVersion}" contains values not declared in `package.version`'';
+                assertion = builtins.all lib.id (
+                  lib.mapAttrsToList (
+                    pname: version: cudb.package.version.${pname}.${version} or null != null
+                  ) pnameVersions
+                );
+              }
+            ]
+          ) releasePackages
+        ) cudb.release.package
+      );
+  };
+}
diff --git a/pkgs/development/cuda-modules/_cuda/default.nix b/pkgs/development/cuda-modules/_cuda/default.nix
index 0f6f80506616..2c1e212c64e3 100644
--- a/pkgs/development/cuda-modules/_cuda/default.nix
+++ b/pkgs/development/cuda-modules/_cuda/default.nix
@@ -12,16 +12,15 @@
 # from import caching, as it should be evaluated once per system, rather than per-system and CUDA package set.)
 
 let
-  lib = import ../../../../lib;
+  inherit (import ./db/nixpkgs_paths.nix) libPath;
+  lib = import libPath;
 in
 lib.fixedPoints.makeExtensible (final: {
   bootstrapData = import ./db/bootstrap {
     inherit lib;
   };
-  db = import ./db {
-    inherit (final) bootstrapData db;
-    inherit lib;
-  };
+  dbEvaluation = import ./db { };
+  db = final.dbEvaluation.config;
   fixups = import ./fixups { inherit lib; };
   lib = import ./lib {
     _cuda = final;
diff --git a/pkgs/development/cuda-modules/_cuda/lib/cuda.nix b/pkgs/development/cuda-modules/_cuda/lib/cuda.nix
index 16f99e57709a..8eb28aa9f823 100644
--- a/pkgs/development/cuda-modules/_cuda/lib/cuda.nix
+++ b/pkgs/development/cuda-modules/_cuda/lib/cuda.nix
@@ -120,6 +120,7 @@
       license.free
       || lib.elem license.shortName [
         "CUDA EULA"
+        "CUDA Toolkit"
         "cuDNN EULA"
         "cuSPARSELt EULA"
         "cuTENSOR EULA"
diff --git a/pkgs/development/cuda-modules/_cuda/lib/db.nix b/pkgs/development/cuda-modules/_cuda/lib/db.nix
new file mode 100644
index 000000000000..c985b86a07e6
--- /dev/null
+++ b/pkgs/development/cuda-modules/_cuda/lib/db.nix
@@ -0,0 +1,200 @@
+{ _cuda, lib }:
+let
+  cudaLib = _cuda.lib;
+  inherit (cudaLib) selectQuantized matchQuantized;
+in
+{
+  _archiveIsAvailableOn =
+    db: hostPlatform: sha256:
+    let
+      archive = db.archive.sha256.${sha256};
+      inherit (archive) systemNv;
+      # NOTE: We haven't moved `cudaCapabilities` &co to the platform yet, so we expect the user to `//`-merge the attribute to `hostPlatform`
+      isJetson = hostPlatform.isJetson or false;
+      systemStringMatches =
+        (isJetson -> db.system.isJetson.${systemNv} or false)
+        && lib.hasAttr db.system.fromNvidia.${systemNv} hostPlatform.system;
+      constraintsSatisfied = builtins.all lib.id (
+        pname: constraints: lib.mapAttrsToList (sign: version: false)
+      ) archive.extraConstraints;
+    in
+    systemStringMatches && constraintsSatisfied;
+
+  solveGreedy =
+    {
+      hostPlatform,
+
+      # ∷ ProductName ⇒ VersionString
+      pinProducts ? {
+        cuda = "12.8.1"; # Example value, for playing in REPL
+        # cudnn = "9.7.1"; # Supported by TRT
+      },
+
+      # ∷ PName ⇒ VersionString
+      pinPackages ? {
+      },
+    }:
+
+    let
+      # Vendor temporarily for REPL usage
+      mkVersionedPackageName =
+        name: version: name + "_" + lib.replaceStrings [ "." ] [ "_" ] (lib.versions.majorMinor version);
+
+      # ∷ Maybe T → T → T
+      maybeOr = maybe: default: if maybe != null then maybe else default;
+
+      inherit (_cuda) db;
+
+      unrecognizedProducts = lib.filterAttrs (
+        name: version: selectQuantized db.release.package.${name} version == null
+      ) pinProducts;
+      unrecognizedPackages = lib.filterAttrs (
+        name: version: selectQuantized db.package.version.${name} version == null
+      ) pinPackages;
+
+      formatPins =
+        pins: lib.concatStringsSep ", " (lib.mapAttrsToList (name: version: "${name}:${version}") pins);
+      formatUnrecognized = kind: errors: ''
+        Requested ${kind} are not in `_cuda.db`: ${formatPins errors}
+      '';
+    in
+
+    assert lib.assertMsg (unrecognizedProducts == { }) (
+      formatUnrecognized "products" unrecognizedProducts
+    );
+    assert lib.assertMsg (unrecognizedPackages == { }) (
+      formatUnrecognized "packages" unrecognizedPackages
+    );
+
+    let
+      archiveIsSupported = archiveIsSupported' db hostPlatform; # ∷ { systemNv, extraConstraints, ... } → Bool
+      archiveIsSupported' =
+        db: hostPlatform: archive:
+        let
+          inherit (archive) systemNv;
+          # NOTE: We haven't moved `cudaCapabilities` &co to the platform yet, so we expect the user to `//`-merge the attribute to `hostPlatform`
+          isJetson = hostPlatform.isJetson or false;
+          systemStringMatches =
+            (isJetson -> db.system.isJetson.${systemNv} or false)
+            && lib.hasAttr hostPlatform.system db.system.fromNvidia.${systemNv};
+          constraintsSatisfied = testAllConstraints archive.extraConstraints;
+        in
+        systemStringMatches && constraintsSatisfied;
+
+      testAllConstraints =
+        constraints: builtins.all lib.id (lib.mapAttrsToList testDepConstraints constraints);
+      testDepConstraints =
+        depName: inequalities:
+        testDepConstraints' solution.${depName}.version or pinProducts.${depName} inequalities;
+      testDepConstraints' =
+        depVersion: inequalities:
+        builtins.all lib.id (
+          lib.mapAttrsToList (
+            sign: version: version == null || predicates.${sign} depVersion version
+          ) inequalities
+        );
+      predicates = {
+        "<" = lib.versionOlder;
+        ">=" = lib.versionAtLeast;
+      };
+
+      # ∷ PName ⇒ VersionString
+      pinnedVersions =
+        lib.concatMapAttrs (
+          productName: productVersion:
+          maybeOr (selectQuantized db.release.package.${productName} productVersion) { }
+        ) pinProducts
+        // lib.mapAttrs (
+          pname: version:
+          lib.last (
+            lib.attrNames (
+              lib.filterAttrs (versionKey: _: matchQuantized version versionKey) db.package.version.${pname}
+            )
+          )
+        ) pinPackages;
+
+      # ∷ PName → { version: VersionString, blobs: SHA256 ⇒ { URL, SystemStringNvidia... } }
+      latestSupported' =
+        pname:
+        lib.last (
+          [ null ]
+          ++ lib.mapAttrsToList (version: blobs: { inherit version blobs; }) supportedArchives.${pname}
+        );
+
+      # ∷ PName ⇒ { version: VersionString, blobs: SHA256 ⇒ { URL, SystemStringNvidia... } }
+      latestSupported = lib.mapAttrs (pname: _: latestSupported' pname) db.package.pname;
+
+      # ∷ PName ⇒ VersionString ⇒ SHA256 ⇒ { URL, SystemStringNvidia, ... }
+      supportedArchives = lib.mapAttrs (
+        pname: _:
+        lib.addErrorContext "while evaluating `supportedArchives' ... ${pname}`" (
+          supportedArchives' db.package.version pname
+        )
+      ) db.package.version;
+
+      # ∷ (PName ⇒ VersionString ⇒ SHA256 ⇒ ()) → PName ⇒ VersionString ⇒ SHA256 ⇒ { URL, SystemStringNvidia, ... }
+      supportedArchives' =
+        knownVersions: pname:
+        lib.concatMapAttrs (
+          version: hashes:
+          let
+            supportedBlobs = lib.concatMapAttrs (
+              sha256: _:
+              let
+                supported = archiveIsSupported archive;
+                archive = db.archive.sha256.${sha256};
+              in
+              lib.optionalAttrs supported { ${sha256} = archive; }
+            ) hashes;
+          in
+          lib.optionalAttrs (supportedBlobs != { }) { ${version} = supportedBlobs; }
+        ) knownVersions.${pname};
+
+      reduceConstraints = lib.mapNullable (
+        archives:
+        builtins.head (
+          lib.mapAttrsToList (
+            sha256: archive:
+            assert (
+              lib.assertMsg (testAllConstraints archive.extraConstraints) "while testing constraints of ${sha256}"
+            );
+            lib.removeAttrs archive [ "extraConstraints" ] // { inherit sha256; }
+          ) archives
+        )
+      );
+
+      solution =
+        # Versioned attributes (e.g. `cudnn_8_9`) kept for compatibility
+        lib.flip lib.concatMapAttrs (lib.removeAttrs db.release.package [ "cuda" ]) (
+          productName: productVersions:
+          lib.concatMapAttrs (
+            _productVersion: packageVersions:
+            lib.mapAttrs' (
+              pname: version:
+              lib.nameValuePair (mkVersionedPackageName productName version) {
+                inherit pname version;
+                src = reduceConstraints (supportedArchives.${pname}.${version} or null);
+              }
+            ) packageVersions
+          ) productVersions
+        )
+        # Unversioned attributes (e.g. `cudnn`) take priority
+        // lib.flip lib.mapAttrs db.package.pname (
+          pname: _: rec {
+            inherit pname;
+            version = maybeOr pinnedVersions.${pname} or null latestSupported.${pname}.version or "UNSUPPORTED";
+            src = reduceConstraints (supportedArchives.${pname}.${version} or null);
+          }
+        );
+    in
+
+    assert builtins.all lib.id (
+      lib.mapAttrsToList (pname: version: matchQuantized solution.${pname}.version version) pinnedVersions
+    );
+
+    lib.addErrorContext
+      "while evaluating _cuda/db/greedy.nix for products: ${formatPins pinProducts}, packages: ${formatPins pinPackages}"
+
+      # ∷ AttrName ⇒ { PName, Maybe Version, Maybe { SHA256, URL, SystemStringNvidia, ... } }
+      solution;
+}
diff --git a/pkgs/development/cuda-modules/_cuda/lib/default.nix b/pkgs/development/cuda-modules/_cuda/lib/default.nix
index b2fe9838de61..6dc6102fb0bf 100644
--- a/pkgs/development/cuda-modules/_cuda/lib/default.nix
+++ b/pkgs/development/cuda-modules/_cuda/lib/default.nix
@@ -45,8 +45,18 @@
     ;
 
   # See ./versions.nix for documentation.
-  inherit (import ./versions.nix { inherit _cuda lib; })
+  inherit (import ./versions.nix { inherit lib; })
     majorMinorPatch
+    matchQuantized
+    quantizeVersion
+    selectQuantized
     trimComponents
     ;
+
+  inherit (import ./db.nix { inherit _cuda lib; })
+    _archiveIsSupported
+    solveGreedy
+    ;
+
+  mkFlagsRaw = import ./flags.nix { inherit _cuda lib; };
 }
diff --git a/pkgs/development/cuda-modules/_cuda/lib/flags.nix b/pkgs/development/cuda-modules/_cuda/lib/flags.nix
new file mode 100644
index 000000000000..1a47ab15cf79
--- /dev/null
+++ b/pkgs/development/cuda-modules/_cuda/lib/flags.nix
@@ -0,0 +1,141 @@
+# NOTE(@SomeoneSerge): Originally implemented by @ConnorBaker, git-blame broken during refactoring
+# TODO(@SomeoneSerge): Verify all definitions have consumers; deduplciate with the rest of _cuda
+
+{ _cuda, lib }:
+let
+  inherit (lib.lists) filter intersectLists;
+  inherit (_cuda.db) cudaCapabilityToInfo allSortedCudaCapabilities;
+  inherit (_cuda.lib)
+    _cudaCapabilityIsDefault
+    _cudaCapabilityIsSupported
+    getRedistSystem
+    ;
+  inherit (_cuda.lib)
+    _evaluateAssertions
+    mkVersionedName
+    ;
+  inherit (builtins) toJSON;
+  inherit (lib) addErrorContext;
+  inherit (lib.lists) subtractLists;
+
+  listOr = lst: default: if lst == [ ] then default else lst;
+
+in
+
+{
+  stdenv,
+  config,
+  cudaMajorMinorVersion,
+}:
+let
+  flags = {
+
+    # NOTE: By virtue of processing a sorted list (allSortedCudaCapabilities), our groups will be sorted.
+
+    architectureSpecificCudaCapabilities = filter (
+      cudaCapability: cudaCapabilityToInfo.${cudaCapability}.isArchitectureSpecific
+    ) allSortedCudaCapabilities;
+
+    familySpecificCudaCapabilities = filter (
+      cudaCapability: cudaCapabilityToInfo.${cudaCapability}.isFamilySpecific
+    ) allSortedCudaCapabilities;
+
+    jetsonCudaCapabilities = filter (
+      cudaCapability: cudaCapabilityToInfo.${cudaCapability}.isJetson
+    ) allSortedCudaCapabilities;
+
+    # The Nix system of the host platform.
+    hostNixSystem = stdenv.hostPlatform.system;
+
+    # The Nix system of the host platform for the CUDA redistributable.
+    hostRedistSystem = getRedistSystem flags.includeJetson stdenv.hostPlatform.system;
+
+    # Sets whether packages should be built with forward compatibility.
+    # TODO(@connorbaker): If the requested CUDA capabilities are not supported by the current CUDA version,
+    # should we throw an evaluation warning and build with forward compatibility?
+    cudaForwardCompat = config.cudaForwardCompat or true;
+
+    # CUDA capabilities which are supported by the current CUDA version.
+    supportedCudaCapabilities = filter (
+      cudaCapability:
+      _cudaCapabilityIsSupported cudaMajorMinorVersion cudaCapabilityToInfo.${cudaCapability}
+    ) allSortedCudaCapabilities;
+
+    # Find the default set of capabilities for this CUDA version using the list of supported capabilities.
+    # Includes only baseline capabilities.
+    defaultCudaCapabilities = filter (
+      cudaCapability:
+      _cudaCapabilityIsDefault cudaMajorMinorVersion cudaCapabilityToInfo.${cudaCapability}
+    ) flags.supportedCudaCapabilities;
+
+    # The resolved requested or default CUDA capabilities.
+    cudaCapabilities = listOr config.cudaCapabilities or [ ] flags.defaultCudaCapabilities;
+
+    # Requested architecture-specific CUDA capabilities.
+    requestedArchitectureSpecificCudaCapabilities = intersectLists flags.architectureSpecificCudaCapabilities flags.cudaCapabilities;
+
+    # Whether the requested CUDA capabilities include architecture-specific CUDA capabilities.
+    hasArchitectureSpecificCudaCapability = flags.requestedArchitectureSpecificCudaCapabilities != [ ];
+
+    # Requested family-specific CUDA capabilities.
+    requestedFamilySpecificCudaCapabilities = intersectLists flags.familySpecificCudaCapabilities flags.cudaCapabilities;
+
+    # Whether the requested CUDA capabilities include family-specific CUDA capabilities.
+    hasFamilySpecificCudaCapability = flags.requestedFamilySpecificCudaCapabilities != [ ];
+
+    # Requested Jetson CUDA capabilities.
+    requestedJetsonCudaCapabilities = intersectLists flags.jetsonCudaCapabilities flags.cudaCapabilities;
+
+    # Whether the requested CUDA capabilities include Jetson CUDA capabilities.
+    includeJetson = flags.requestedJetsonCudaCapabilities != [ ];
+  };
+  assertions =
+    let
+      # Jetson devices cannot be targeted by the same binaries which target non-Jetson devices. While
+      # NVIDIA provides both `linux-aarch64` and `linux-sbsa` packages, which both target `aarch64`,
+      # they are built with different settings and cannot be mixed.
+      jetsonMesssagePrefix = "Jetson CUDA capabilities (${toJSON flags.requestedJetsonCudaCapabilities})";
+
+      # Remove all known capabilities from the user's list to find unrecognized capabilities.
+      unrecognizedCudaCapabilities = subtractLists allSortedCudaCapabilities flags.cudaCapabilities;
+
+      # Remove all supported capabilities from the user's list to find unsupported capabilities.
+      unsupportedCudaCapabilities = subtractLists flags.supportedCudaCapabilities flags.cudaCapabilities;
+    in
+    [
+      {
+        message = "Unrecognized CUDA capabilities: ${toJSON unrecognizedCudaCapabilities}";
+        assertion = unrecognizedCudaCapabilities == [ ];
+      }
+      {
+        message = "Unsupported CUDA capabilities: ${toJSON unsupportedCudaCapabilities}";
+        assertion = unsupportedCudaCapabilities == [ ];
+      }
+      {
+        message =
+          "${jetsonMesssagePrefix} require hostPlatform (currently ${flags.hostNixSystem}) "
+          + "to be aarch64-linux";
+        assertion = flags.includeJetson -> flags.hostNixSystem == "aarch64-linux";
+      }
+      {
+        message =
+          let
+            # Find the capabilities which are not Jetson capabilities.
+            requestedNonJetsonCudaCapabilities = subtractLists (
+              flags.requestedJetsonCudaCapabilities
+              ++ flags.requestedArchitectureSpecificCudaCapabilities
+              ++ flags.requestedFamilySpecificCudaCapabilities
+            ) flags.cudaCapabilities;
+          in
+          "${jetsonMesssagePrefix} cannot be specified with non-Jetson capabilities "
+          + "(${toJSON requestedNonJetsonCudaCapabilities})";
+        assertion = flags.includeJetson -> flags.requestedJetsonCudaCapabilities == flags.cudaCapabilities;
+      }
+    ];
+
+  assertCondition = addErrorContext "while evaluating ${mkVersionedName "cudaPackages" cudaMajorMinorVersion}.backendStdenv" (
+    _evaluateAssertions assertions
+  );
+in
+assert assertCondition;
+flags
diff --git a/pkgs/development/cuda-modules/_cuda/lib/redist.nix b/pkgs/development/cuda-modules/_cuda/lib/redist.nix
index a7053dc582c4..c7ff4e0f8040 100644
--- a/pkgs/development/cuda-modules/_cuda/lib/redist.nix
+++ b/pkgs/development/cuda-modules/_cuda/lib/redist.nix
@@ -181,7 +181,7 @@
   mkRedistUrl =
     redistName: relativePath:
     lib.concatStringsSep "/" (
-      [ _cuda.db.redistUrlPrefix ]
+      [ (lib.removeSuffix "/" _cuda.db.base_url) ]
       ++ (
         if redistName != "tensorrt" then
           [
diff --git a/pkgs/development/cuda-modules/_cuda/lib/versions.nix b/pkgs/development/cuda-modules/_cuda/lib/versions.nix
index e231f795f13f..0c5dc69512da 100644
--- a/pkgs/development/cuda-modules/_cuda/lib/versions.nix
+++ b/pkgs/development/cuda-modules/_cuda/lib/versions.nix
@@ -1,8 +1,5 @@
-{ _cuda, lib }:
-let
-  cudaLib = _cuda.lib;
-in
-{
+{ lib }:
+rec {
   /**
     Extracts the major, minor, and patch version from a string.
 
@@ -29,7 +26,7 @@ in
     ```
     :::
   */
-  majorMinorPatch = cudaLib.trimComponents 3;
+  majorMinorPatch = trimComponents 3;
 
   /**
     Get a version string with no more than than the specified number of components.
@@ -69,11 +66,59 @@ in
     ```
     :::
   */
-  trimComponents =
-    n: v:
-    lib.pipe v [
-      lib.splitVersion
-      (lib.take n)
-      (lib.concatStringsSep ".")
-    ];
+  trimComponents = n: v: lib.concatStringsSep "." (quantizeVersion n v);
+
+  /**
+    ```nix
+    quantizeVersion 2 "1.2.3"
+    => [ "1" "2" ]
+    ```
+  */
+  quantizeVersion = components: version: lib.take components (lib.versions.splitVersion version);
+
+  /*
+    ∷ VersionString → Bool
+
+    Test equality of versions quantized to highest common precision.
+
+    ```nix
+    matchQuantized "12" "12.2"
+    => true
+    ```
+
+    ```nix
+    matchQuantized "12" "11.8"
+    => false
+    ```
+  */
+  matchQuantized =
+    v1: v2:
+    let
+      components1 = lib.length (lib.versions.splitVersion v1);
+      components2 = lib.length (lib.versions.splitVersion v2);
+      components = lib.min components1 components2;
+    in
+    quantizeVersion components v1 == quantizeVersion components v2;
+
+  /*
+    ∷ (VersionString ⇒ T) → VersionString → T
+
+    ```nix
+    selectQuantized { "11.8" = "11.8.0"; "12.0" = "12.0.1"; } "12"
+    => "12.0.1"
+    ```
+
+    ```nix
+    selectQuantized { "11.8" = "11.8.0"; "12.0" = "12.0.1"; } "13"
+    => null
+    ```
+  */
+  selectQuantized =
+    versions: versionQuery:
+    assert builtins.isString versionQuery;
+    assert builtins.isAttrs versions;
+    lib.last (
+      [ null ]
+      ++ lib.attrValues (lib.filterAttrs (version: _: matchQuantized versionQuery version) versions)
+    );
 }
diff --git a/pkgs/development/cuda-modules/cudatoolkit/redist-wrapper.nix b/pkgs/development/cuda-modules/cudatoolkit/redist-wrapper.nix
index b9a58b8d6b36..1ca571e4b792 100644
--- a/pkgs/development/cuda-modules/cudatoolkit/redist-wrapper.nix
+++ b/pkgs/development/cuda-modules/cudatoolkit/redist-wrapper.nix
@@ -81,6 +81,6 @@ else
 
     meta = with lib; {
       description = "Wrapper substituting the deprecated runfile-based CUDA installation";
-      license = licenses.nvidiaCuda;
+      license = licenses.nvidiaCudaRedist;
     };
   }
diff --git a/pkgs/development/cuda-modules/generic-builders/manifest.nix b/pkgs/development/cuda-modules/generic-builders/manifest.nix
index 36872cf9682f..3d74ef686368 100644
--- a/pkgs/development/cuda-modules/generic-builders/manifest.nix
+++ b/pkgs/development/cuda-modules/generic-builders/manifest.nix
@@ -34,7 +34,6 @@ let
     lists
     strings
     trivial
-    licenses
     teams
     sourceTypes
     ;
@@ -324,33 +323,15 @@ in
     description = "${redistribRelease.name}. By downloading and using the packages you accept the terms and conditions of the ${finalAttrs.meta.license.shortName}";
     sourceProvenance = [ sourceTypes.binaryNativeCode ];
     broken = lists.any trivial.id (attrsets.attrValues finalAttrs.brokenConditions);
-    platforms = trivial.pipe supportedRedistSystems [
-      # Map each redist system to the equivalent nix systems.
-      (lib.concatMap _cuda.lib.getNixSystems)
-      # Take all the unique values.
-      lib.unique
-      # Sort the list.
-      lib.naturalSort
-    ];
+    platforms = builtins.attrNames (
+      lib.concatMapAttrs (name: _: _cuda.db.system.fromNvidia.${name}) _cuda.db.package.systemsNv.${pname}
+    );
     badPlatforms =
       let
         isBadPlatform = lists.any trivial.id (attrsets.attrValues finalAttrs.badPlatformsConditions);
       in
       lists.optionals isBadPlatform finalAttrs.meta.platforms;
-    license =
-      if redistName == "cuda" then
-        # Add the package-specific license.
-        let
-          licensePath =
-            if redistribRelease.license_path != null then
-              redistribRelease.license_path
-            else
-              "${pname}/LICENSE.txt";
-          url = "https://developer.download.nvidia.com/compute/cuda/redist/${licensePath}";
-        in
-        lib.licenses.nvidiaCudaRedist // { inherit url; }
-      else
-        licenses.unfree;
+    license = _cuda.db.license.compiled.${_cuda.db.package.license.${pname}};
     teams = [ teams.cuda ];
   };
 })).overrideAttrs
diff --git a/pkgs/development/cuda-modules/modules/generic/manifests/default.nix b/pkgs/development/cuda-modules/modules/generic/manifests/default.nix
index c30589af6219..b1e53153502f 100644
--- a/pkgs/development/cuda-modules/modules/generic/manifests/default.nix
+++ b/pkgs/development/cuda-modules/modules/generic/manifests/default.nix
@@ -1,7 +1,22 @@
 { lib, config, ... }:
+let
+  inherit (lib)
+    trivial
+    types
+    ;
+in
 {
   options.generic.manifests = {
-    feature = import ./feature/manifest.nix { inherit lib config; };
-    redistrib = import ./redistrib/manifest.nix { inherit lib; };
+    feature = lib.mkOption {
+      description = "Feature manifest is an attribute set which includes a mapping from package name to release";
+      example = trivial.importJSON ../../../cuda/manifests/feature_11.5.2.json;
+      type = types.submodule { imports = [ ./feature/manifest.nix ]; };
+    };
+
+    redistrib = lib.mkOption {
+      description = "Redistributable manifest is an attribute set which includes a mapping from package name to release";
+      example = trivial.importJSON ../../../cuda/manifests/redistrib_11.5.2.json;
+      type = types.submodule { imports = [ ./redistrib/manifest.nix ]; };
+    };
   };
 }
diff --git a/pkgs/development/cuda-modules/modules/generic/manifests/feature/manifest.nix b/pkgs/development/cuda-modules/modules/generic/manifests/feature/manifest.nix
index 984668ac34bb..5e071847bb39 100644
--- a/pkgs/development/cuda-modules/modules/generic/manifests/feature/manifest.nix
+++ b/pkgs/development/cuda-modules/modules/generic/manifests/feature/manifest.nix
@@ -1,10 +1,14 @@
-{ lib, config, ... }:
+{ lib, ... }:
 let
-  inherit (lib) options trivial types;
-  Release = import ./release.nix { inherit lib config; };
+  inherit (lib) types;
+  inherit (types) attrsOf submodule;
+  outputsOption = import ./outputs.nix { inherit lib; };
 in
-options.mkOption {
-  description = "Feature manifest is an attribute set which includes a mapping from package name to release";
-  example = trivial.importJSON ../../../../cuda/manifests/feature_11.5.2.json;
-  type = types.attrsOf Release.type;
+{
+  freeformType = attrsOf (
+    attrsOf (submodule {
+      options.outputs = outputsOption;
+      _file = ./outputs.nix;
+    })
+  );
 }
diff --git a/pkgs/development/cuda-modules/modules/generic/manifests/feature/package.nix b/pkgs/development/cuda-modules/modules/generic/manifests/feature/package.nix
deleted file mode 100644
index 2563598a7829..000000000000
--- a/pkgs/development/cuda-modules/modules/generic/manifests/feature/package.nix
+++ /dev/null
@@ -1,10 +0,0 @@
-{ lib, ... }:
-let
-  inherit (lib) options types;
-  Outputs = import ./outputs.nix { inherit lib; };
-in
-options.mkOption {
-  description = "Package in the manifest";
-  example = (import ./release.nix { inherit lib; }).linux-x86_64;
-  type = types.submodule { options.outputs = Outputs; };
-}
diff --git a/pkgs/development/cuda-modules/modules/generic/manifests/feature/release.nix b/pkgs/development/cuda-modules/modules/generic/manifests/feature/release.nix
deleted file mode 100644
index 6754ae56e0b0..000000000000
--- a/pkgs/development/cuda-modules/modules/generic/manifests/feature/release.nix
+++ /dev/null
@@ -1,10 +0,0 @@
-{ lib, config, ... }:
-let
-  inherit (lib) options types;
-  Package = import ./package.nix { inherit lib config; };
-in
-options.mkOption {
-  description = "Release is an attribute set which includes a mapping from platform to package";
-  example = (import ./manifest.nix { inherit lib; }).cuda_cccl;
-  type = types.attrsOf Package.type;
-}
diff --git a/pkgs/development/cuda-modules/modules/generic/manifests/redistrib/manifest.nix b/pkgs/development/cuda-modules/modules/generic/manifests/redistrib/manifest.nix
index b6f765a38a07..0289ec1ac603 100644
--- a/pkgs/development/cuda-modules/modules/generic/manifests/redistrib/manifest.nix
+++ b/pkgs/development/cuda-modules/modules/generic/manifests/redistrib/manifest.nix
@@ -1,14 +1,15 @@
 { lib, ... }:
 let
-  inherit (lib) options trivial types;
+  inherit (lib)
+    options
+    types
+    ;
   Release = import ./release.nix { inherit lib; };
 in
-options.mkOption {
-  description = "Redistributable manifest is an attribute set which includes a mapping from package name to release";
-  example = trivial.importJSON ../../../../cuda/manifests/redistrib_11.5.2.json;
-  type = types.submodule {
+{
+  keepIndent = {
     # Allow any attribute name as these will be the package names
-    freeformType = types.attrsOf Release.type;
+    freeformType = types.attrsOf Release;
     options = {
       release_date = options.mkOption {
         description = "Release date of the manifest";
@@ -29,5 +30,7 @@ options.mkOption {
         default = null;
       };
     };
+    _file = ./manifest.nix;
   };
 }
+.keepIndent
diff --git a/pkgs/development/cuda-modules/modules/generic/manifests/redistrib/package.nix b/pkgs/development/cuda-modules/modules/generic/manifests/redistrib/package.nix
index bf3bd478a123..15bf0472b54e 100644
--- a/pkgs/development/cuda-modules/modules/generic/manifests/redistrib/package.nix
+++ b/pkgs/development/cuda-modules/modules/generic/manifests/redistrib/package.nix
@@ -1,10 +1,6 @@
 { lib, ... }:
 let
   inherit (lib) options types;
-in
-options.mkOption {
-  description = "Package in the manifest";
-  example = (import ./release.nix { inherit lib; }).linux-x86_64;
   type = types.submodule {
     options = {
       relative_path = options.mkOption {
@@ -29,4 +25,5 @@ options.mkOption {
       };
     };
   };
-}
+in
+type
diff --git a/pkgs/development/cuda-modules/modules/generic/manifests/redistrib/release.nix b/pkgs/development/cuda-modules/modules/generic/manifests/redistrib/release.nix
index 0165ecbb08bc..ff44eebfe669 100644
--- a/pkgs/development/cuda-modules/modules/generic/manifests/redistrib/release.nix
+++ b/pkgs/development/cuda-modules/modules/generic/manifests/redistrib/release.nix
@@ -1,36 +1,57 @@
 { lib, ... }:
 let
-  inherit (lib) options types;
+  inherit (lib) types;
+  inherit (lib.options) mkOption;
   Package = import ./package.nix { inherit lib; };
+
 in
-options.mkOption {
-  description = "Release is an attribute set which includes a mapping from platform to package";
-  example = (import ./manifest.nix { inherit lib; }).cuda_cccl;
-  type = types.submodule {
-    # Allow any attribute name as these will be the platform names
-    freeformType = types.attrsOf Package.type;
+types.submodule (
+  { options, ... }:
+  {
+    freeformType = types.attrsOf (
+      if options.cuda_variant.isDefined then types.attrsOf Package else Package
+    );
     options = {
-      name = options.mkOption {
+      name = mkOption {
         description = "Full name of the package";
         example = "CXX Core Compute Libraries";
-        type = types.str;
+        type = types.nullOr types.str;
+        default = null;
       };
-      license = options.mkOption {
+      license = mkOption {
         description = "License of the package";
         example = "CUDA Toolkit";
-        type = types.str;
+        type = types.nullOr types.str;
+        default = null;
       };
-      license_path = options.mkOption {
+      license_path = mkOption {
         description = "Path to the license of the package";
         example = "cuda_cccl/LICENSE.txt";
         default = null;
         type = types.nullOr types.str;
       };
-      version = options.mkOption {
+      version = mkOption {
         description = "Version of the package";
         example = "11.5.62";
         type = types.str;
       };
+      cuda_variant = lib.mkOption {
+        type = types.listOf types.str;
+        example = [
+          "11"
+          "12"
+        ];
+      };
+      _recurseForTags = lib.mkOption {
+        type = types.bool;
+        default = options.cuda_variant.isDefined;
+        internal = true;
+        readOnly = true;
+      };
     };
-  };
-}
+
+    # Handled by `freeformType.apply` in `manifest.nix`
+
+    _file = ./release.nix;
+  }
+)
diff --git a/pkgs/test/cuda/default.nix b/pkgs/test/cuda/default.nix
index bfe5d1c909c1..380fc6de8576 100644
--- a/pkgs/test/cuda/default.nix
+++ b/pkgs/test/cuda/default.nix
@@ -2,6 +2,12 @@
   lib,
   recurseIntoAttrs,
 
+  cmark,
+  formats,
+  nixosOptionsDoc,
+  runCommand,
+  _cuda,
+
   cudaPackages,
 
   cudaPackages_11_0,
@@ -34,6 +40,15 @@ let
       "cuda-library-samples"
       "saxpy"
     ];
+
+  inherit (_cuda) db dbEvaluation;
+  # Based on nixos/doc/manual/default.nix
+  prefixesToStrip = [ ((toString dbEvaluation._module.specialArgs.modulesPath or ../../../.) + "/") ];
+  stripAnyPrefixes = lib.flip (lib.foldr lib.removePrefix) prefixesToStrip;
+  dbDocs = nixosOptionsDoc {
+    inherit (dbEvaluation) options;
+    transformOptions = opt: opt // { declarations = map stripAnyPrefixes opt.declarations; };
+  };
 in
 (lib.trivial.pipe args [
   (lib.filterAttrs (name: _: lib.hasPrefix "cudaPackages" name))
@@ -46,3 +61,26 @@ in
   ))
   recurseIntoAttrs
 ])
+// {
+  db = (formats.json { }).generate "cudb.json" dbEvaluation.validConfig;
+  dbDocs = dbDocs // {
+    html =
+      runCommand "cudb-options.html"
+        {
+          nativeBuildInputs = [ cmark ];
+          src = dbDocs.optionsCommonMark;
+        }
+        ''
+          cat << EOF > "$out"
+          <!DOCTYPE html>
+          <html>
+          <head><meta charset="utf-8"></head>
+          <body>
+          EOF
+
+          cmark "$src" >> "$out"
+
+          echo "</body></html>" >> "$out"
+        '';
+  };
+}
