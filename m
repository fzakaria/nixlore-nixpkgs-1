From: "winston" <hey@winston.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] wasmtime: add version 29
Date: Mon, 31 Mar 2025 11:01:59 +0000
Message-ID: <394870.patch.347b30f36f47@nixpkgs.nixlore.dev>
In-Reply-To: <394870@nixpkgs.nixlore.dev>
References: <394870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394870/commits/347b30f36f47d24931b848a6b12d6675f8934e29
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wasmtime introduced breaking changes to the C API sometime between v33
and v36. Since both neovim and tree-sitter track the same version of
wasmtime (v29.0.1) this adds a package tracking that major version.
Loosening the `EXACT` specifier in neovim's CMakeLists worked until v33.
---
 pkgs/by-name/wa/wasmtime/package.nix | 34 +++++++++++++++++++++++++---
 pkgs/top-level/all-packages.nix      |  2 ++
 2 files changed, 33 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wa/wasmtime/package.nix b/pkgs/by-name/wa/wasmtime/package.nix
index 3788dee242c9..27afd7e0b184 100644
--- a/pkgs/by-name/wa/wasmtime/package.nix
+++ b/pkgs/by-name/wa/wasmtime/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   rustPlatform,
   fetchFromGitHub,
+  fetchpatch,
   buildPackages,
   cmake,
   installShellFiles,
@@ -10,23 +11,50 @@
   nix-update-script,
   enableShared ? !stdenv.hostPlatform.isStatic,
   enableStatic ? stdenv.hostPlatform.isStatic,
+  majorVersion ? "38",
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "wasmtime";
-  version = "38.0.3";
+  version =
+    {
+      "29" = "29.0.1";
+      "38" = "38.0.3";
+    }
+    .${majorVersion};
 
   src = fetchFromGitHub {
     owner = "bytecodealliance";
     repo = "wasmtime";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-eszpPYtueCuAMIVrWKagS1qFCWGd0rVFTsCqRYaSGu4=";
+    hash =
+      {
+        "29" = "sha256-BYTPBerWCDGqcN3TpMLhtL92f413IjCgGDQqQUu5D7Y=";
+        "38" = "sha256-eszpPYtueCuAMIVrWKagS1qFCWGd0rVFTsCqRYaSGu4=";
+      }
+      .${majorVersion};
     fetchSubmodules = true;
   };
 
+  cargoPatches = lib.optionals (lib.versionOlder finalAttrs.version "30") [
+    (fetchpatch {
+      url = "https://github.com/bytecodealliance/wasmtime/commit/73ff15fb7f758c5f88952b1a0dc36a47f2665c4e.patch";
+      hash = "sha256-S8mroaw8nSTH1sExHajeYZRF0SeEUz2w+xpOxTqRMas=";
+    })
+  ];
+
+  cargoHash =
+    {
+      "29" = "sha256-oRkZHAovgS5i8ScXpvkLYkC3x0qxwAfmBd5EPjwgyEI=";
+      "38" = "sha256-agTF0GszX1f6oqo9oIPMD/GSmwbL8Ovg52TmtPq/z78=";
+    }
+    .${majorVersion};
+
+  # release predates the lint, causes a build failure
+  RUSTFLAGS = lib.optionalString (lib.versionOlder finalAttrs.version "30") "-Amismatched_lifetime_syntaxes";
+
   # Disable cargo-auditable until https://github.com/rust-secure-code/cargo-auditable/issues/124 is solved.
   auditable = false;
 
-  cargoHash = "sha256-agTF0GszX1f6oqo9oIPMD/GSmwbL8Ovg52TmtPq/z78=";
   cargoBuildFlags = [
     "--package"
     "wasmtime-cli"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1b22561d3a3a..806f0dc0a927 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4188,6 +4188,8 @@ with pkgs;
     stdenv = clangStdenv;
   };
 
+  wasmtime_29 = pkgs.wasmtime.override { majorVersion = "29"; };
+
   woodpecker-agent = callPackage ../development/tools/continuous-integration/woodpecker/agent.nix { };
 
   woodpecker-cli = callPackage ../development/tools/continuous-integration/woodpecker/cli.nix { };
