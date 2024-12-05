From: "Ben" <benjamin_an@yahoo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] buildPgrxExtension: add cargoPackageFlags
Date: Thu, 05 Dec 2024 19:24:22 +0000
Message-ID: <362172.patch.47e7ffae7235@nixpkgs.nixlore.dev>
In-Reply-To: <362172@nixpkgs.nixlore.dev>
References: <362172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362172/commits/47e7ffae72353f7a7dbc0c0449cad26b32529644
X-GitHub-Login: benan789
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/rust/cargo-pgrx/buildPgrxExtension.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/rust/cargo-pgrx/buildPgrxExtension.nix b/pkgs/development/tools/rust/cargo-pgrx/buildPgrxExtension.nix
index d557e13b04ea..ff2a872716e2 100644
--- a/pkgs/development/tools/rust/cargo-pgrx/buildPgrxExtension.nix
+++ b/pkgs/development/tools/rust/cargo-pgrx/buildPgrxExtension.nix
@@ -51,13 +51,13 @@
 , buildType ? "release"
 , buildFeatures ? [ ]
 , cargoBuildFlags ? [ ]
+, cargoPackageFlags ? [ ]
 , postgresql
 # cargo-pgrx calls rustfmt on generated bindings, this is not strictly necessary, so we avoid the
 # dependency here. Set to false and provide rustfmt in nativeBuildInputs, if you need it, e.g.
 # if you include the generated code in the output via postInstall.
 , useFakeRustfmt ? true
 , usePgTestCheckFeature ? true
-, member ? null
 , ...
 } @ args:
 let
@@ -128,10 +128,10 @@ let
       PGRX_BUILD_FLAGS="--frozen -j $NIX_BUILD_CORES ${builtins.concatStringsSep " " cargoBuildFlags}" \
       ${lib.optionalString stdenv.hostPlatform.isDarwin ''RUSTFLAGS="''${RUSTFLAGS:+''${RUSTFLAGS} }-Clink-args=-Wl,-undefined,dynamic_lookup"''} \
       cargo pgrx package \
-        ${lib.optionalString (member != null) "--package ${member}"} \
         --pg-config ${lib.getDev postgresql}/bin/pg_config \
         ${maybeDebugFlag} \
         --features "${builtins.concatStringsSep " " buildFeatures}" \
+        ${builtins.concatStringsSep " " cargoPackageFlags} \
         --out-dir "$out"
 
       ${maybeLeaveBuildAndTestSubdir}
