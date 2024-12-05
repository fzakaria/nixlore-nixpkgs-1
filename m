From: "Ben" <benjamin_an@yahoo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] buildPgrxExtension: allow --package flag in cargo pgrx package
Date: Thu, 05 Dec 2024 19:24:21 +0000
Message-ID: <362172.patch.1d187f767c56@nixpkgs.nixlore.dev>
In-Reply-To: <362172@nixpkgs.nixlore.dev>
References: <362172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362172/commits/1d187f767c5658b436e3bd4ea0af72ee080248e4
X-GitHub-Login: benan789
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/rust/cargo-pgrx/buildPgrxExtension.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/tools/rust/cargo-pgrx/buildPgrxExtension.nix b/pkgs/development/tools/rust/cargo-pgrx/buildPgrxExtension.nix
index 785a500c3917..d557e13b04ea 100644
--- a/pkgs/development/tools/rust/cargo-pgrx/buildPgrxExtension.nix
+++ b/pkgs/development/tools/rust/cargo-pgrx/buildPgrxExtension.nix
@@ -57,6 +57,7 @@
 # if you include the generated code in the output via postInstall.
 , useFakeRustfmt ? true
 , usePgTestCheckFeature ? true
+, member ? null
 , ...
 } @ args:
 let
@@ -127,6 +128,7 @@ let
       PGRX_BUILD_FLAGS="--frozen -j $NIX_BUILD_CORES ${builtins.concatStringsSep " " cargoBuildFlags}" \
       ${lib.optionalString stdenv.hostPlatform.isDarwin ''RUSTFLAGS="''${RUSTFLAGS:+''${RUSTFLAGS} }-Clink-args=-Wl,-undefined,dynamic_lookup"''} \
       cargo pgrx package \
+        ${lib.optionalString (member != null) "--package ${member}"} \
         --pg-config ${lib.getDev postgresql}/bin/pg_config \
         ${maybeDebugFlag} \
         --features "${builtins.concatStringsSep " " buildFeatures}" \
