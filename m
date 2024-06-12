From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] haskell.lib.compose.justStaticExecutables: Unforbid references to GHC for backport
Date: Wed, 12 Jun 2024 10:29:44 +0000
Message-ID: <319295.patch.df030aca8b94@nixpkgs.nixlore.dev>
In-Reply-To: <319295@nixpkgs.nixlore.dev>
References: <319295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319295/commits/df030aca8b941a123104e949fc7d245bf9be6612
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/haskell.section.md   | 25 +++++++++++--------
 .../haskell-modules/generic-builder.nix       |  5 ++--
 .../haskell-modules/lib/compose.nix           |  3 ++-
 3 files changed, 19 insertions(+), 14 deletions(-)

diff --git a/doc/languages-frameworks/haskell.section.md b/doc/languages-frameworks/haskell.section.md
index e363e90854ad..3843f3a36eee 100644
--- a/doc/languages-frameworks/haskell.section.md
+++ b/doc/languages-frameworks/haskell.section.md
@@ -934,25 +934,28 @@ for this to work.
   unable to remove the references to the dependency's store path that module
   contains. (See [nixpkgs#164630][164630] for more information.)
 
-  Importing the `Paths_*` module may cause builds to fail with this message:
-
-  ```
-  error: output '/nix/store/64k8iw0ryz76qpijsnl9v87fb26v28z8-my-haskell-package-1.0.0.0' is not allowed to refer to the following paths:
-           /nix/store/5q5s4a07gaz50h04zpfbda8xjs8wrnhg-ghc-9.6.3
-  ```
-
-  If that happens, first disable the check for GHC references and rebuild the
-  derivation:
+  Nixpkgs unstable and releases from 24.11 onwards will verify that such
+  references are eliminated and fail the build if they are not.
+  You can opt in to this new behavior as follows:
 
   ```nix
   pkgs.haskell.lib.overrideCabal
     (pkgs.haskell.lib.justStaticExecutables my-haskell-package)
     (drv: {
-      disallowGhcReference = false;
+      disallowGhcReference = true;
     })
   ```
 
-  Then use `strings` to determine which libraries are responsible:
+  on the package you are statically linking with `justStaticExecutables`.
+  After doing so, importing the `Paths_*` module may cause builds to fail with this message:
+
+  ```
+  error: output '/nix/store/64k8iw0ryz76qpijsnl9v87fb26v28z8-my-haskell-package-1.0.0.0' is not allowed to refer to the following paths:
+           /nix/store/5q5s4a07gaz50h04zpfbda8xjs8wrnhg-ghc-9.6.3
+  ```
+
+  If that happens, temporarily disable the check for GHC references and rebuild the
+  derivation. Then use `strings` to determine which libraries are responsible:
 
   ```
   $ nix-build ...
diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
index 8c639262b2c6..e383af0b4228 100644
--- a/pkgs/development/haskell-modules/generic-builder.nix
+++ b/pkgs/development/haskell-modules/generic-builder.nix
@@ -114,8 +114,9 @@ in
 , disallowedRequisites ? []
   # Whether to allow the produced output to refer to `ghc`.
   #
-  # This is used by `haskell.lib.justStaticExecutables` to help prevent static
-  # Haskell binaries from having erroneous dependencies on GHC.
+  # This can be used in conjunction with `haskell.lib.justStaticExecutables`
+  # to help prevent static Haskell binaries from having erroneous dependencies
+  # on GHC.
   #
   # Generated `Paths_*` modules include paths for the runtime library
   # directory (and similar) of the package being built. If the `Paths_*`
diff --git a/pkgs/development/haskell-modules/lib/compose.nix b/pkgs/development/haskell-modules/lib/compose.nix
index 492091ef35fc..3717ed98d4a1 100644
--- a/pkgs/development/haskell-modules/lib/compose.nix
+++ b/pkgs/development/haskell-modules/lib/compose.nix
@@ -300,7 +300,8 @@ rec {
       # Remove every directory which could have links to other store paths.
       rm -rf $out/lib $out/nix-support $out/share/doc
     '';
-    disallowGhcReference = true;
+    # We don't do this yet in 24.05. Unstable has it, and 24.11 will have it.
+    # disallowGhcReference = true;
   });
 
   /* Build a source distribution tarball instead of using the source files
