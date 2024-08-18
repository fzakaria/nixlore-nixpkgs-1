From: "Ivan Trubach" <mr.trubach@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] applyPatches: move documentation to the Nixpkgs manual
Date: Sun, 18 Aug 2024 11:00:24 +0000
Message-ID: <335579.patch.4fbdb505d76f@nixpkgs.nixlore.dev>
In-Reply-To: <335579@nixpkgs.nixlore.dev>
References: <335579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335579/commits/4fbdb505d76f21d6522c758ad5b94498f8200266
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../trivial-build-helpers.chapter.md          | 38 +++++++++++++++++++
 .../trivial-builders/default.nix              | 20 +---------
 2 files changed, 40 insertions(+), 18 deletions(-)

diff --git a/doc/build-helpers/trivial-build-helpers.chapter.md b/doc/build-helpers/trivial-build-helpers.chapter.md
index 8af68845202f..fabd7196cc0d 100644
--- a/doc/build-helpers/trivial-build-helpers.chapter.md
+++ b/doc/build-helpers/trivial-build-helpers.chapter.md
@@ -156,6 +156,44 @@ runCommandWith {
 ```
 :::
 
+## `applyPatches` {#trivial-builder-applyPatches}
+
+Applies a list of patches to a source directory like [`patchPhase`](#ssec-patch-phase).
+
+`src :: Path | Derivation`
+:   The path to the source directory to patch.
+
+`name :: String` (optional)
+:   The name that Nix will append to the store path in the same way that
+    `stdenv.mkDerivation` uses its `name` attribute. If not set, default is
+    computed from the [basename](https://nixos.org/manual/nix/stable/language/builtins.html#builtins-baseNameOf)
+    of the `src` if it is a path or `src.name` if `src` has `name` attribute.
+
+`patches :: [Path | Derivation]`
+:   The list of patches to apply like [`patches`](#var-stdenv-patches) argument
+    of `stdenv.mkDerivation`.
+
+`prePatch :: String` (optional)
+:   Shell commands to run before applying patches.
+
+`postPatch :: String` (optional)
+:   Shell commands to run after applying patches.
+
+::: {.example #ex-applypatches-nixpkgs}
+# Patching Nixpkgs with `applyPatches`
+
+```nix
+applyPatches {
+  src = pkgs.path;
+  patches = [
+    (pkgs.fetchpatch {
+      url = "https://github.com/NixOS/nixpkgs/commit/1f770d20550a413e508e081ddc08464e9d08ba3d.patch";
+      hash = "sha256-uXrn1hWfI72QQ8oSTOUps9UZwqF2QwzmkiMPH07on9o=";
+    })
+  ];
+}
+```
+:::
 
 ## Writing text files {#trivial-builder-text-writing}
 
diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
index 3bccc871a7dc..a1c4d44879e1 100644
--- a/pkgs/build-support/trivial-builders/default.nix
+++ b/pkgs/build-support/trivial-builders/default.nix
@@ -828,24 +828,8 @@ rec {
   */
   copyPathsToStore = builtins.map copyPathToStore;
 
-  # TODO: move applyPatches docs to the Nixpkgs manual
-  /* Applies a list of patches to a source directory.
-
-    Example:
-
-    # Patching nixpkgs:
-
-    applyPatches {
-      src = pkgs.path;
-      patches = [
-        (pkgs.fetchpatch {
-          url = "https://github.com/NixOS/nixpkgs/commit/1f770d20550a413e508e081ddc08464e9d08ba3d.patch";
-          sha256 = "1nlzx171y3r3jbk0qhvnl711kmdk57jlq4na8f8bs8wz2pbffymr";
-        })
-      ];
-    }
-
-   */
+  # Docs in doc/build-helpers/trivial-build-helpers.chapter.md
+  # See https://nixos.org/manual/nixpkgs/unstable/#trivial-builder-applyPatches
   applyPatches =
     { src
     , name ? (if builtins.typeOf src == "path"
