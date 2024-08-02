From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] lix: add withNixDebug overrideable
Date: Fri, 02 Aug 2024 15:00:35 +0000
Message-ID: <331794.patch.ca4f305bbbdb@nixpkgs.nixlore.dev>
In-Reply-To: <331794@nixpkgs.nixlore.dev>
References: <331794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331794/commits/ca4f305bbbdb599be23c55771aee65c068aacbfa
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch was produced by running the following script in the nixpkgs root:

```nix
let
  pkgs = import ./. { };
  inherit (pkgs) stdenv lib git lixVersions;
  derivationsOnly =
    name: value:
    let
      result = builtins.tryEval value;
    in
    result.success && lib.isDerivation result.value;
  derivations = lib.unique (lib.attrValues (lib.filterAttrs derivationsOnly lixVersions));
in
map (
  package:
  stdenv.mkDerivation {
    name = "set-NIX_DEBUG-on-${package.name}.patch";
    inherit (package) src;
    nativeBuildInputs = [ git ];
    buildPhase = ''
      export HOME=$(mktemp -d)
      git init .
      git add -A .
      git config --global user.email "nixpkgs"
      git config --global user.name "nixpkgs"
      git commit -m "initial"

      grep -r -l -Z -e 'env."NIX_LOG_FD".*"2"' src | \
        xargs -0 sed -i '/NIX_LOG_FD.*2/a \    env["NIX_DEBUG"] = "@NIX_DEBUG@";'
    '';

    installPhase = ''
      git diff | sed '/index/d' > $out
    '';
  }
) derivations
```
---
 pkgs/tools/package-management/lix/common.nix      | 15 ++++++++++++++-
 pkgs/tools/package-management/lix/default.nix     |  1 +
 .../lix/patches/set-NIX_DEBUG-on-lix-2.90.patch   | 11 +++++++++++
 3 files changed, 26 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/tools/package-management/lix/patches/set-NIX_DEBUG-on-lix-2.90.patch

diff --git a/pkgs/tools/package-management/lix/common.nix b/pkgs/tools/package-management/lix/common.nix
index f349e06f54fe..e1ab7796a3e3 100644
--- a/pkgs/tools/package-management/lix/common.nix
+++ b/pkgs/tools/package-management/lix/common.nix
@@ -13,6 +13,7 @@
   docCargoHash ? null,
   docCargoLock ? null,
   patches ? [ ],
+  withNixDebugPatch ? null,
   maintainers ? lib.teams.lix.members,
 }@args:
 assert (hash == null) -> (src != null);
@@ -63,6 +64,7 @@ assert (hash == null) -> (src != null);
   rapidcheck,
   Security,
   sqlite,
+  substitute,
   util-linuxMinimal,
   xz,
   nixosTests,
@@ -80,11 +82,15 @@ assert (hash == null) -> (src != null);
   # RISC-V support in progress https://github.com/seccomp/libseccomp/pull/50
   withLibseccomp ? lib.meta.availableOn stdenv.hostPlatform libseccomp,
   libseccomp,
+  # If non-`null`, the string value is what the environment variable `NIX_DEBUG`
+  # is set to when building any derivation. See the Nixpkgs manual for more.
+  withNixDebug ? null,
 
   confDir,
   stateDir,
   storeDir,
 }:
+assert lib.assertMsg ((withNixDebug != null) -> (withNixDebugPatch != null)) "Setting `withNixDebug` means `withNixDebugPatch` patch must be specified.";
 assert lib.assertMsg (docCargoHash != null || docCargoLock != null) "Either `lix-doc`'s cargoHash using `docCargoHash` or `lix-doc`'s `cargoLock.lockFile` using `docCargoLock` must be set!";
 stdenv.mkDerivation {
   pname = "lix";
@@ -92,7 +98,14 @@ stdenv.mkDerivation {
   version = "${version}${suffix}";
   VERSION_SUFFIX = suffix;
 
-  inherit src patches;
+  inherit src;
+
+  patches = patches ++ lib.optionals (withNixDebug != null) [
+    (substitute {
+      src = withNixDebugPatch;
+      substitutions = [ "--subst-var-by" "NIX_DEBUG" (toString withNixDebug) ];
+    })
+  ];
 
   outputs =
     [
diff --git a/pkgs/tools/package-management/lix/default.nix b/pkgs/tools/package-management/lix/default.nix
index 40e32f06a29e..e71c6d8acd38 100644
--- a/pkgs/tools/package-management/lix/default.nix
+++ b/pkgs/tools/package-management/lix/default.nix
@@ -54,6 +54,7 @@ lib.makeExtensible (self: ({
       version = "2.90.0";
       hash = "sha256-f8k+BezKdJfmE+k7zgBJiohtS3VkkriycdXYsKOm3sc=";
       docCargoHash = "sha256-vSf9MyD2XzofZlbzsmh6NP69G+LiX72GX4Um9UJp3dc=";
+      withNixDebugPatch = ./patches/set-NIX_DEBUG-on-lix-2.90.patch;
     }
   );
 
diff --git a/pkgs/tools/package-management/lix/patches/set-NIX_DEBUG-on-lix-2.90.patch b/pkgs/tools/package-management/lix/patches/set-NIX_DEBUG-on-lix-2.90.patch
new file mode 100644
index 000000000000..21baf98f808f
--- /dev/null
+++ b/pkgs/tools/package-management/lix/patches/set-NIX_DEBUG-on-lix-2.90.patch
@@ -0,0 +1,11 @@
+diff --git a/src/libstore/build/local-derivation-goal.cc b/src/libstore/build/local-derivation-goal.cc
+--- a/src/libstore/build/local-derivation-goal.cc
++++ b/src/libstore/build/local-derivation-goal.cc
+@@ -1164,6 +1164,7 @@ void LocalDerivationGoal::initEnv()
+        may change that in the future. So tell the builder which file
+        descriptor to use for that. */
+     env["NIX_LOG_FD"] = "2";
++    env["NIX_DEBUG"] = "@NIX_DEBUG@";
+ 
+     /* Trigger colored output in various tools. */
+     env["TERM"] = "xterm-256color";
