From: "Alice Carroll" <git@alice-carroll.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildRustPackage: fallback to `package.default-run` for `meta.mainProgram`
Date: Thu, 09 May 2024 04:12:33 +0000
Message-ID: <310273.patch.e03c083553f5@nixpkgs.nixlore.dev>
In-Reply-To: <310273@nixpkgs.nixlore.dev>
References: <310273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310273/commits/e03c083553f56f953d6758d78438112b195c50ef
X-GitHub-Login: magistau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If a derivation built with `buildRustPackage` does not specify `meta.mainProgram`,
but the source has a `Cargo.toml` manifest with `package.default-run` specified,
`meta.mainProgram` can be set to the same value.
See also [cargo documentation on package.default-run](https://doc.rust-lang.org/cargo/reference/manifest.html#the-default-run-field).
---
 .../rust/build-rust-package/default.nix       | 19 ++++++++++++++++++-
 1 file changed, 18 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/rust/build-rust-package/default.nix b/pkgs/build-support/rust/build-rust-package/default.nix
index cd90c68c7930..e3211f41c473 100644
--- a/pkgs/build-support/rust/build-rust-package/default.nix
+++ b/pkgs/build-support/rust/build-rust-package/default.nix
@@ -44,6 +44,7 @@
 , buildFeatures ? [ ]
 , checkFeatures ? buildFeatures
 , useNextest ? false
+, cargoToml ? null
 # Enable except on aarch64 pkgsStatic, where we use lld for reasons
 , auditable ? !cargo-auditable.meta.broken && !(stdenv.hostPlatform.isStatic && stdenv.hostPlatform.isAarch64 && !stdenv.hostPlatform.isDarwin)
 
@@ -88,6 +89,20 @@ let
     RUSTFLAGS = args.RUSTFLAGS or "";
     originalCargoToml = src + /Cargo.toml; # profile info is later extracted
   };
+  manifestPath =
+    if cargoToml != null then cargoToml else
+    stdenv.mkDerivation {
+      name = "${name}-Cargo.toml";
+      inherit src srcs sourceRoot preUnpack unpackPhase postUnpack;
+      patches = cargoPatches;
+      dontConfigure = true;
+      dontBuild = true;
+      installPhase = ''
+        cp Cargo.toml "$out"
+      '';
+    }
+  ;
+  manifest = lib.importTOML manifestPath;
 
 in
 
@@ -95,7 +110,7 @@ in
 # See https://os.phil-opp.com/testing/ for more information.
 assert useSysroot -> !(args.doCheck or true);
 
-stdenv.mkDerivation ((removeAttrs args [ "depsExtraArgs" "cargoUpdateHook" "cargoLock" ]) // lib.optionalAttrs useSysroot {
+stdenv.mkDerivation ((removeAttrs args [ "depsExtraArgs" "cargoUpdateHook" "cargoLock" "cargoToml" ]) // lib.optionalAttrs useSysroot {
   RUSTFLAGS = "--sysroot ${sysroot} " + (args.RUSTFLAGS or "");
 } // {
   inherit buildAndTestSubdir cargoDeps;
@@ -166,5 +181,7 @@ stdenv.mkDerivation ((removeAttrs args [ "depsExtraArgs" "cargoUpdateHook" "carg
       # Rust is currently unable to target the n32 ABI
       lib.systems.inspect.patterns.isMips64n32
     ];
+  } // lib.optionalAttrs (manifest ? package.default-run) {
+    mainProgram = manifest.package.default-run;
   } // meta;
 })
