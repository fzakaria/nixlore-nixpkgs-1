From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] swiftpm2nix: migrate to Swift suite directory
Date: Wed, 17 Jul 2024 16:16:41 +0000
Message-ID: <327960.patch.2709408a3374@nixpkgs.nixlore.dev>
In-Reply-To: <327960@nixpkgs.nixlore.dev>
References: <327960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327960/commits/2709408a33749bb630ab56e5b5c46a5cda0bbf82
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since they are from the same team.
---
 pkgs/development/compilers/swift/default.nix  |  2 +
 .../compilers/swift/swiftpm2nix/default.nix   | 26 +++++++++
 .../compilers/swift/swiftpm2nix/support.nix   | 57 +++++++++++++++++++
 .../swift/swiftpm2nix/swiftpm2nix.sh          | 45 +++++++++++++++
 .../development/tools/swiftpm2nix/default.nix | 26 ---------
 .../development/tools/swiftpm2nix/support.nix | 57 -------------------
 .../tools/swiftpm2nix/swiftpm2nix.sh          | 45 ---------------
 pkgs/top-level/all-packages.nix               |  4 +-
 8 files changed, 131 insertions(+), 131 deletions(-)
 create mode 100644 pkgs/development/compilers/swift/swiftpm2nix/default.nix
 create mode 100644 pkgs/development/compilers/swift/swiftpm2nix/support.nix
 create mode 100755 pkgs/development/compilers/swift/swiftpm2nix/swiftpm2nix.sh
 delete mode 100644 pkgs/development/tools/swiftpm2nix/default.nix
 delete mode 100644 pkgs/development/tools/swiftpm2nix/support.nix
 delete mode 100755 pkgs/development/tools/swiftpm2nix/swiftpm2nix.sh

diff --git a/pkgs/development/compilers/swift/default.nix b/pkgs/development/compilers/swift/default.nix
index 2a56a03766b9..fede34c8b0c2 100644
--- a/pkgs/development/compilers/swift/default.nix
+++ b/pkgs/development/compilers/swift/default.nix
@@ -108,6 +108,8 @@ let
 
     swift-format = callPackage ./swift-format { };
 
+    swiftpm2nix = callPackage ./swiftpm2nix { };
+
   };
 
 in self
diff --git a/pkgs/development/compilers/swift/swiftpm2nix/default.nix b/pkgs/development/compilers/swift/swiftpm2nix/default.nix
new file mode 100644
index 000000000000..26713860e198
--- /dev/null
+++ b/pkgs/development/compilers/swift/swiftpm2nix/default.nix
@@ -0,0 +1,26 @@
+{ lib, stdenv, callPackage, makeWrapper, jq, nix-prefetch-git }:
+
+stdenv.mkDerivation {
+  name = "swiftpm2nix";
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  dontUnpack = true;
+
+  installPhase = ''
+    install -vD ${./swiftpm2nix.sh} $out/bin/swiftpm2nix
+    wrapProgram $out/bin/$name \
+      --prefix PATH : ${lib.makeBinPath [ jq nix-prefetch-git ]} \
+  '';
+
+  preferLocalBuild = true;
+
+  passthru = callPackage ./support.nix { };
+
+  meta = {
+    description = "Generate a Nix expression to fetch swiftpm dependencies";
+    mainProgram = "swiftpm2nix";
+    maintainers = lib.teams.swift.members;
+    platforms = lib.platforms.all;
+  };
+}
diff --git a/pkgs/development/compilers/swift/swiftpm2nix/support.nix b/pkgs/development/compilers/swift/swiftpm2nix/support.nix
new file mode 100644
index 000000000000..3debda233c5f
--- /dev/null
+++ b/pkgs/development/compilers/swift/swiftpm2nix/support.nix
@@ -0,0 +1,57 @@
+{ lib, fetchgit, formats }:
+let
+  inherit (lib) concatStrings listToAttrs makeOverridable mapAttrsToList nameValuePair;
+  json = formats.json { };
+in rec {
+
+  # Derive a pin file from workspace state.
+  mkPinFile = workspaceState:
+    assert workspaceState.version >= 5 && workspaceState.version <= 6;
+    json.generate "Package.resolved" {
+      version = 1;
+      object.pins = map (dep: {
+        package = dep.packageRef.name;
+        repositoryURL = dep.packageRef.location;
+        state = dep.state.checkoutState;
+      }) workspaceState.object.dependencies;
+    };
+
+  # Make packaging helpers from swiftpm2nix generated output.
+  helpers = generated: let
+    inherit (import generated) workspaceStateFile hashes;
+    workspaceState = lib.importJSON workspaceStateFile;
+    pinFile = mkPinFile workspaceState;
+  in rec {
+
+    # Create fetch expressions for dependencies.
+    sources = listToAttrs (
+      map (dep: nameValuePair dep.subpath (fetchgit {
+        url = dep.packageRef.location;
+        rev = dep.state.checkoutState.revision;
+        sha256 = hashes.${dep.subpath};
+        fetchSubmodules = true;
+      })) workspaceState.object.dependencies
+    );
+
+    # Configure phase snippet for use in packaging.
+    configure = ''
+      mkdir -p .build/checkouts
+      ln -sf ${pinFile} ./Package.resolved
+      install -m 0600 ${workspaceStateFile} ./.build/workspace-state.json
+    ''
+      + concatStrings (mapAttrsToList (name: src: ''
+        ln -s '${src}' '.build/checkouts/${name}'
+      '') sources)
+      + ''
+        # Helper that makes a swiftpm dependency mutable by copying the source.
+        swiftpmMakeMutable() {
+          local orig="$(readlink .build/checkouts/$1)"
+          rm .build/checkouts/$1
+          cp -r "$orig" .build/checkouts/$1
+          chmod -R u+w .build/checkouts/$1
+        }
+      '';
+
+  };
+
+}
diff --git a/pkgs/development/compilers/swift/swiftpm2nix/swiftpm2nix.sh b/pkgs/development/compilers/swift/swiftpm2nix/swiftpm2nix.sh
new file mode 100755
index 000000000000..eda7f475064a
--- /dev/null
+++ b/pkgs/development/compilers/swift/swiftpm2nix/swiftpm2nix.sh
@@ -0,0 +1,45 @@
+#!/usr/bin/env bash
+
+# Generates a Nix expression to fetch swiftpm dependencies, and a
+# configurePhase snippet to prepare a working directory for swift-build.
+
+set -eu -o pipefail
+shopt -s lastpipe
+
+stateFile=".build/workspace-state.json"
+if [[ ! -f "$stateFile" ]]; then
+  echo >&2 "Missing $stateFile. Run 'swift package resolve' first."
+  exit 1
+fi
+
+stateVersion="$(jq .version $stateFile)"
+if [[ $stateVersion -lt 5 || $stateVersion -gt 6 ]]; then
+  echo >&2 "Unsupported $stateFile version"
+  exit 1
+fi
+
+# Iterate dependencies and prefetch.
+hashes=""
+jq -r '.object.dependencies[] | "\(.subpath) \(.packageRef.location) \(.state.checkoutState.revision)"' $stateFile \
+| while read -r name url rev; do
+  echo >&2 "-- Fetching $name"
+  sha256="$(nix-prefetch-git --fetch-submodules $url $rev | jq -r .sha256)"
+  hashes+="
+    \"$name\" = \"$sha256\";"
+  echo >&2
+done
+hashes+=$'\n'"  "
+
+# Generate output.
+mkdir -p nix
+# Copy the workspace state, but clear 'artifacts'.
+jq '.object.artifacts = []' < $stateFile > nix/workspace-state.json
+# Build an expression for fetching sources, and preparing the working directory.
+cat > nix/default.nix << EOF
+# This file was generated by swiftpm2nix.
+{
+  workspaceStateFile = ./workspace-state.json;
+  hashes = {$hashes};
+}
+EOF
+echo >&2 "-- Generated ./nix"
diff --git a/pkgs/development/tools/swiftpm2nix/default.nix b/pkgs/development/tools/swiftpm2nix/default.nix
deleted file mode 100644
index 26713860e198..000000000000
--- a/pkgs/development/tools/swiftpm2nix/default.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{ lib, stdenv, callPackage, makeWrapper, jq, nix-prefetch-git }:
-
-stdenv.mkDerivation {
-  name = "swiftpm2nix";
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  dontUnpack = true;
-
-  installPhase = ''
-    install -vD ${./swiftpm2nix.sh} $out/bin/swiftpm2nix
-    wrapProgram $out/bin/$name \
-      --prefix PATH : ${lib.makeBinPath [ jq nix-prefetch-git ]} \
-  '';
-
-  preferLocalBuild = true;
-
-  passthru = callPackage ./support.nix { };
-
-  meta = {
-    description = "Generate a Nix expression to fetch swiftpm dependencies";
-    mainProgram = "swiftpm2nix";
-    maintainers = lib.teams.swift.members;
-    platforms = lib.platforms.all;
-  };
-}
diff --git a/pkgs/development/tools/swiftpm2nix/support.nix b/pkgs/development/tools/swiftpm2nix/support.nix
deleted file mode 100644
index 3debda233c5f..000000000000
--- a/pkgs/development/tools/swiftpm2nix/support.nix
+++ /dev/null
@@ -1,57 +0,0 @@
-{ lib, fetchgit, formats }:
-let
-  inherit (lib) concatStrings listToAttrs makeOverridable mapAttrsToList nameValuePair;
-  json = formats.json { };
-in rec {
-
-  # Derive a pin file from workspace state.
-  mkPinFile = workspaceState:
-    assert workspaceState.version >= 5 && workspaceState.version <= 6;
-    json.generate "Package.resolved" {
-      version = 1;
-      object.pins = map (dep: {
-        package = dep.packageRef.name;
-        repositoryURL = dep.packageRef.location;
-        state = dep.state.checkoutState;
-      }) workspaceState.object.dependencies;
-    };
-
-  # Make packaging helpers from swiftpm2nix generated output.
-  helpers = generated: let
-    inherit (import generated) workspaceStateFile hashes;
-    workspaceState = lib.importJSON workspaceStateFile;
-    pinFile = mkPinFile workspaceState;
-  in rec {
-
-    # Create fetch expressions for dependencies.
-    sources = listToAttrs (
-      map (dep: nameValuePair dep.subpath (fetchgit {
-        url = dep.packageRef.location;
-        rev = dep.state.checkoutState.revision;
-        sha256 = hashes.${dep.subpath};
-        fetchSubmodules = true;
-      })) workspaceState.object.dependencies
-    );
-
-    # Configure phase snippet for use in packaging.
-    configure = ''
-      mkdir -p .build/checkouts
-      ln -sf ${pinFile} ./Package.resolved
-      install -m 0600 ${workspaceStateFile} ./.build/workspace-state.json
-    ''
-      + concatStrings (mapAttrsToList (name: src: ''
-        ln -s '${src}' '.build/checkouts/${name}'
-      '') sources)
-      + ''
-        # Helper that makes a swiftpm dependency mutable by copying the source.
-        swiftpmMakeMutable() {
-          local orig="$(readlink .build/checkouts/$1)"
-          rm .build/checkouts/$1
-          cp -r "$orig" .build/checkouts/$1
-          chmod -R u+w .build/checkouts/$1
-        }
-      '';
-
-  };
-
-}
diff --git a/pkgs/development/tools/swiftpm2nix/swiftpm2nix.sh b/pkgs/development/tools/swiftpm2nix/swiftpm2nix.sh
deleted file mode 100755
index eda7f475064a..000000000000
--- a/pkgs/development/tools/swiftpm2nix/swiftpm2nix.sh
+++ /dev/null
@@ -1,45 +0,0 @@
-#!/usr/bin/env bash
-
-# Generates a Nix expression to fetch swiftpm dependencies, and a
-# configurePhase snippet to prepare a working directory for swift-build.
-
-set -eu -o pipefail
-shopt -s lastpipe
-
-stateFile=".build/workspace-state.json"
-if [[ ! -f "$stateFile" ]]; then
-  echo >&2 "Missing $stateFile. Run 'swift package resolve' first."
-  exit 1
-fi
-
-stateVersion="$(jq .version $stateFile)"
-if [[ $stateVersion -lt 5 || $stateVersion -gt 6 ]]; then
-  echo >&2 "Unsupported $stateFile version"
-  exit 1
-fi
-
-# Iterate dependencies and prefetch.
-hashes=""
-jq -r '.object.dependencies[] | "\(.subpath) \(.packageRef.location) \(.state.checkoutState.revision)"' $stateFile \
-| while read -r name url rev; do
-  echo >&2 "-- Fetching $name"
-  sha256="$(nix-prefetch-git --fetch-submodules $url $rev | jq -r .sha256)"
-  hashes+="
-    \"$name\" = \"$sha256\";"
-  echo >&2
-done
-hashes+=$'\n'"  "
-
-# Generate output.
-mkdir -p nix
-# Copy the workspace state, but clear 'artifacts'.
-jq '.object.artifacts = []' < $stateFile > nix/workspace-state.json
-# Build an expression for fetching sources, and preparing the working directory.
-cat > nix/default.nix << EOF
-# This file was generated by swiftpm2nix.
-{
-  workspaceStateFile = ./workspace-state.json;
-  hashes = {$hashes};
-}
-EOF
-echo >&2 "-- Generated ./nix"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d503b2b695ec..933d8980c83e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16654,9 +16654,7 @@ with pkgs;
   svdtools = callPackage ../development/embedded/svdtools { };
 
   swiftPackages = recurseIntoAttrs (callPackage ../development/compilers/swift { });
-  inherit (swiftPackages) swift swiftpm sourcekit-lsp swift-format;
-
-  swiftpm2nix = callPackage ../development/tools/swiftpm2nix { };
+  inherit (swiftPackages) swift swiftpm sourcekit-lsp swift-format swiftpm2nix;
 
   swiProlog = callPackage ../development/compilers/swi-prolog {
     inherit (darwin.apple_sdk.frameworks) Security;
