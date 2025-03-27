From: "Maximilian Bosch" <mb@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] buildPgrxExtension: enable building workspaces
Date: Thu, 27 Mar 2025 11:22:11 +0000
Message-ID: <393689.patch.b9f016123873@nixpkgs.nixlore.dev>
In-Reply-To: <393689@nixpkgs.nixlore.dev>
References: <393689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393689/commits/b9f016123873aada469020b2508e37a39971a90d
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doing

    cargoBuildFlags = [ "-p" "foo" ]

doesn't work here since this gets only passed to PGRX_BUILD_FLAGS which
in turn is used by `cargo build`.

This means that pgrx itself doesn't know of the workspace setup and
fails with

    Error:
    0: Couldn't get manifest path
    1: `pgrx` requires a root package in a workspace when `--package` is not specified.

This patch introduces another flag called `cargoPgrxFlags` to do the
right thing, i.e. to pass this to each pgrx invocation.

Using `cargoBuildFlags` is not reasonable here since `cargo build`
accepts flags that may not be valid when invoking `cargo pgrx` (e.g. `-r`).
---
 .../tools/rust/cargo-pgrx/buildPgrxExtension.nix            | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/rust/cargo-pgrx/buildPgrxExtension.nix b/pkgs/development/tools/rust/cargo-pgrx/buildPgrxExtension.nix
index 504ad1a0bbdf..19e1711ff9aa 100644
--- a/pkgs/development/tools/rust/cargo-pgrx/buildPgrxExtension.nix
+++ b/pkgs/development/tools/rust/cargo-pgrx/buildPgrxExtension.nix
@@ -53,6 +53,7 @@
   buildType ? "release",
   buildFeatures ? [ ],
   cargoBuildFlags ? [ ],
+  cargoPgrxFlags ? [ ],
   postgresql,
   # cargo-pgrx calls rustfmt on generated bindings, this is not strictly necessary, so we avoid the
   # dependency here. Set to false and provide rustfmt in nativeBuildInputs, if you need it, e.g.
@@ -115,6 +116,8 @@ let
     "usePgTestCheckFeature"
   ];
 
+  cargoPgrxFlags' = lib.escapeShellArgs cargoPgrxFlags;
+
   # so we don't accidentally `(rustPlatform.buildRustPackage argsForBuildRustPackage) // { ... }` because
   # we forgot parentheses
   finalArgs = argsForBuildRustPackage // {
@@ -140,6 +143,7 @@ let
       PGRX_BUILD_FLAGS="--frozen -j $NIX_BUILD_CORES ${builtins.concatStringsSep " " cargoBuildFlags}" \
       ${lib.optionalString stdenv.hostPlatform.isDarwin ''RUSTFLAGS="''${RUSTFLAGS:+''${RUSTFLAGS} }-Clink-args=-Wl,-undefined,dynamic_lookup"''} \
       cargo pgrx package \
+        ${cargoPgrxFlags'} \
         --pg-config ${lib.getDev postgresql}/bin/pg_config \
         ${maybeDebugFlag} \
         --features "${builtins.concatStringsSep " " buildFeatures}" \
@@ -159,7 +163,7 @@ let
 
       ${maybeEnterBuildAndTestSubdir}
 
-      cargo-pgrx pgrx stop all
+      cargo-pgrx pgrx stop all ${cargoPgrxFlags'}
 
       mv $out/${postgresql}/* $out
       rm -rf $out/nix
