From: "Rebecca Turner" <rbt@sent.as>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] lixPackages.lix_2_92: init
Date: Thu, 20 Mar 2025 01:02:09 +0000
Message-ID: <391423.patch.a638d786ec51@nixpkgs.nixlore.dev>
In-Reply-To: <391423@nixpkgs.nixlore.dev>
References: <391423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391423/commits/a638d786ec51b9a79b4429ec92dd23ee89902903
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is messy and probably breaks the builds for other Lix versions, but
I can clean it up before review
---
 .../package-management/lix/common-lix.nix     | 26 +++++--
 pkgs/tools/package-management/lix/default.nix | 70 +++++++++++++++++--
 .../package-management/lix/doc/default.nix    | 37 +++++++---
 3 files changed, 116 insertions(+), 17 deletions(-)

diff --git a/pkgs/tools/package-management/lix/common-lix.nix b/pkgs/tools/package-management/lix/common-lix.nix
index 2e23c9c9e049..7fa1bc5fc48d 100644
--- a/pkgs/tools/package-management/lix/common-lix.nix
+++ b/pkgs/tools/package-management/lix/common-lix.nix
@@ -3,6 +3,7 @@
   suffix ? "",
   version,
   src,
+  docSourceRoot,
   docCargoDeps,
   patches ? [ ],
   maintainers ? lib.teams.lix.members,
@@ -18,6 +19,7 @@
   busybox-sandbox-shell,
   bzip2,
   callPackage,
+  capnproto,
   curl,
   cmake,
   doxygen,
@@ -44,13 +46,14 @@
   python3,
   pkg-config,
   rapidcheck,
+  rustc,
   Security,
   sqlite,
   util-linuxMinimal,
   xz,
   nixosTests,
   lix-doc ? callPackage ./doc {
-    inherit src;
+    inherit src docSourceRoot;
     version = "${version}${suffix}";
     cargoDeps = docCargoDeps;
   },
@@ -71,7 +74,7 @@
 let
   isLegacyParser = lib.versionOlder version "2.91";
 in
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "lix";
 
   version = "${version}${suffix}";
@@ -100,7 +103,14 @@ stdenv.mkDerivation {
       meson
       ninja
       cmake
-      python3
+      # python3.withPackages does not splice properly, see https://github.com/NixOS/nixpkgs/issues/305858
+      (python3.pythonOnBuildForHost.withPackages (p: [
+        p.pytest
+        p.pytest-xdist
+        p.python-frontmatter
+      ]))
+      rustc
+      capnproto
 
       # Tests
       git
@@ -134,6 +144,7 @@ stdenv.mkDerivation {
       rapidcheck
       toml11
       lix-doc
+      capnproto
     ]
     ++ lib.optionals (!isLegacyParser) [ pegtl ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [ Security ]
@@ -200,6 +211,13 @@ stdenv.mkDerivation {
 
   ninjaFlags = [ "-v" ];
 
+  cargoDeps = docCargoDeps;
+
+  # Meson allows referencing a /usr/share/cargo/registry shaped thing for subproject sources.
+  # Turns out the Nix-generated Cargo dependencies are named the same as they
+  # would be in a Cargo registry cache.
+  MESON_PACKAGE_CACHE_DIR = finalAttrs.cargoDeps;
+
   postInstall =
     lib.optionalString enableDocumentation ''
       mkdir -p $doc/nix-support
@@ -299,4 +317,4 @@ stdenv.mkDerivation {
     outputsToInstall = [ "out" ] ++ lib.optional enableDocumentation "man";
     mainProgram = "nix";
   };
-}
+})
diff --git a/pkgs/tools/package-management/lix/default.nix b/pkgs/tools/package-management/lix/default.nix
index 20772ce156b7..cc2ce88dd794 100644
--- a/pkgs/tools/package-management/lix/default.nix
+++ b/pkgs/tools/package-management/lix/default.nix
@@ -5,9 +5,12 @@
   callPackage,
   fetchgit,
   fetchFromGitHub,
+  fetchpatch,
   rustPlatform,
   Security,
   newScope,
+  editline,
+  ncurses,
 
   storeDir ? "/nix/store",
   stateDir ? "/nix/var",
@@ -56,6 +59,30 @@ let
             requiredSystemFeatures = [ ];
           };
 
+      editline = editline.overrideAttrs (prev: {
+        patches = (prev.patches or [ ]) ++ [
+          # Recognize `Alt-Left` and `Alt-Right` for navigating by words in more
+          # terminals/shells/platforms.
+          #
+          # See: https://github.com/troglobit/editline/pull/70
+          (fetchpatch {
+            url = "https://github.com/troglobit/editline/commit/fb4d7268de024ed31ad2417f533cc0cbc2cd9b29.diff";
+            hash = "sha256-5zMsmpU5zFoffRUwFhI/vP57pEhGotcMPgn9AfI1SNg=";
+          })
+        ];
+
+        configureFlags = (prev.configureFlags or [ ]) ++ [
+          # Enable SIGSTOP (Ctrl-Z) behavior.
+          (lib.enableFeature true "sigstop")
+          # Enable ANSI arrow keys.
+          (lib.enableFeature true "arrow-keys")
+          # Use termcap library to query terminal size.
+          (lib.enableFeature true "termcap")
+        ];
+
+        propagatedBuildInputs = (prev.propagatedBuildInputs or [ ]) ++ [ ncurses ];
+      });
+
       # NOTE: The `common-*.nix` helpers contain a top-level function which
       # takes the Lix source to build and version information. We use the
       # outer `callPackage` for that.
@@ -84,11 +111,13 @@ lib.makeExtensible (self: {
         hash = "sha256-f8k+BezKdJfmE+k7zgBJiohtS3VkkriycdXYsKOm3sc=";
       };
 
+      docSourceRoot = "lix-doc";
+
       docCargoDeps = rustPlatform.fetchCargoVendor {
         name = "lix-doc-${version}";
         inherit src;
         allowGitDependencies = false;
-        sourceRoot = "${src.name or src}/lix-doc";
+        sourceRoot = "${src.name or src}/${docSourceRoot}";
         hash = "sha256-VPcrf78gfLlkTRrcbLkPgLOk0o6lsOJBm6HYLvavpNU=";
       };
     };
@@ -115,11 +144,13 @@ lib.makeExtensible (self: {
         hash = "sha256-hiGtfzxFkDc9TSYsb96Whg0vnqBVV7CUxyscZNhed0U=";
       };
 
+      docSourceRoot = "lix-doc";
+
       docCargoDeps = rustPlatform.fetchCargoVendor {
         name = "lix-doc-${version}";
         inherit src;
         allowGitDependencies = false;
-        sourceRoot = "${src.name or src}/lix-doc";
+        sourceRoot = "${src.name or src}/${docSourceRoot}";
         hash = "sha256-U820gvcbQIBaFr2OWPidfFIDXycDFGgXX1NpWDDqENs=";
       };
     };
@@ -135,6 +166,37 @@ lib.makeExtensible (self: {
     };
   };
 
-  latest = self.lix_2_91;
-  stable = self.lix_2_91;
+  lix_2_92 = self.makeLixScope {
+    lix = rec {
+      version = "2.92.0";
+
+      src = fetchFromGitHub {
+        owner = "lix-project";
+        repo = "lix";
+        rev = version;
+        hash = "sha256-CCKIAE84dzkrnlxJCKFyffAxP3yfsOAbdvydUGqq24g=";
+      };
+
+      docSourceRoot = "lix/lix-doc";
+
+      docCargoDeps = rustPlatform.fetchCargoVendor {
+        name = "lix-doc-${version}";
+        inherit src;
+        allowGitDependencies = false;
+        hash = "sha256-YMyNOXdlx0I30SkcmdW/6DU0BYc3ZOa2FMJSKMkr7I8=";
+      };
+    };
+
+    nix-eval-jobs = rec {
+      version = "2.92.0";
+      src = fetchgit {
+        url = "https://git.lix.systems/lix-project/nix-eval-jobs.git";
+        rev = version;
+        hash = "sha256-tPr61X9v/OMVt7VXOs1RRStciwN8gDGxEKx+h0/Fg48=";
+      };
+    };
+  };
+
+  latest = self.lix_2_92;
+  stable = self.lix_2_92;
 })
diff --git a/pkgs/tools/package-management/lix/doc/default.nix b/pkgs/tools/package-management/lix/doc/default.nix
index 3e61dc917579..c29004255608 100644
--- a/pkgs/tools/package-management/lix/doc/default.nix
+++ b/pkgs/tools/package-management/lix/doc/default.nix
@@ -1,16 +1,35 @@
 {
+  lib,
   src,
   rustPlatform,
   version,
   cargoDeps,
+  docSourceRoot,
 }:
 
-rustPlatform.buildRustPackage {
-  pname = "lix-doc";
-  sourceRoot = "${src.name or src}/lix-doc";
-  inherit
-    version
-    src
-    cargoDeps
-    ;
-}
+rustPlatform.buildRustPackage (
+  {
+    pname = "lix-doc";
+    inherit
+      version
+      src
+      cargoDeps
+      ;
+  }
+  // (
+    # Lix 2.92 and above has a Cargo workspace described in `Cargo.toml`. This
+    # means that even though the `lix-doc` crate is in `docSourceRoot`, the
+    # `Cargo.lock` is in the top-level source directory.
+    #
+    # In earlier versions, the `Cargo.lock` is in `docSourceRoot` directly, so
+    # we use that as the `sourceRoot`.
+    if lib.versionAtLeast version "2.92" then
+      {
+        buildAndTestSubdir = docSourceRoot;
+      }
+    else
+      {
+        sourceRoot = "${src.name or src}/${docSourceRoot}";
+      }
+  )
+)
