From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] hdr10plus: Use cargo-wrapper for cargo-c
Date: Tue, 24 Jun 2025 19:50:24 +0000
Message-ID: <419668.patch.fbee5abbf759@nixpkgs.nixlore.dev>
In-Reply-To: <419668@nixpkgs.nixlore.dev>
References: <419668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419668/commits/fbee5abbf7594eb07abc1890c549cbb24a07d0b6
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hd/hdr10plus/package.nix | 190 +++++++++++++-------------
 1 file changed, 96 insertions(+), 94 deletions(-)

diff --git a/pkgs/by-name/hd/hdr10plus/package.nix b/pkgs/by-name/hd/hdr10plus/package.nix
index 675e5247256b..a3f7a611fdae 100644
--- a/pkgs/by-name/hd/hdr10plus/package.nix
+++ b/pkgs/by-name/hd/hdr10plus/package.nix
@@ -4,7 +4,6 @@
   rust,
   rustPlatform,
   hdr10plus_tool,
-  cargo-c,
   fontconfig,
 }:
 
@@ -12,100 +11,103 @@ let
   inherit (lib) optionals concatStringsSep;
   inherit (rust.envVars) setEnv;
 in
-rustPlatform.buildRustPackage (finalAttrs: {
-  __structuredAttrs = true;
-
-  pname = "hdr10plus";
-  version = "2.1.3";
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  inherit (hdr10plus_tool)
-    src
-    useFetchCargoVendor
-    cargoDeps
-    cargoHash
-    ;
-
-  nativeBuildInputs = [ cargo-c ];
-  buildInputs = [ fontconfig ];
-
-  cargoCFlags = [
-    "--package=hdr10plus"
-    "--frozen"
-    "--prefix=${placeholder "out"}"
-    "--includedir=${placeholder "dev"}/include"
-    "--pkgconfigdir=${placeholder "dev"}/lib/pkgconfig"
-    "--target=${stdenv.hostPlatform.rust.rustcTarget}"
-  ];
-
-  # mirror Cargo flags
-  cargoCBuildFlags =
-    optionals (finalAttrs.cargoBuildType != "debug") [
-      "--profile=${finalAttrs.cargoBuildType}"
-    ]
-    ++ optionals (finalAttrs.cargoBuildNoDefaultFeatures) [
-      "--no-default-features"
-    ]
-    ++ optionals (finalAttrs.cargoBuildFeatures != [ ]) [
-      "--features=${concatStringsSep "," finalAttrs.cargoBuildFeatures}"
+rustPlatform.buildRustPackage.override
+  (old: {
+    cargo = old.cargo.withCommands (c: [ c.cargo-c ]);
+  })
+  (finalAttrs: {
+    __structuredAttrs = true;
+
+    pname = "hdr10plus";
+    version = "2.1.3";
+
+    outputs = [
+      "out"
+      "dev"
     ];
 
-  cargoCTestFlags =
-    optionals (finalAttrs.cargoCheckType != "debug") [
-      "--profile=${finalAttrs.cargoCheckType}"
-    ]
-    ++ optionals (finalAttrs.cargoCheckNoDefaultFeatures) [
-      "--no-default-features"
-    ]
-    ++ optionals (finalAttrs.cargoCheckFeatures != [ ]) [
-      "--features=${concatStringsSep "," finalAttrs.cargoCheckFeatures}"
+    inherit (hdr10plus_tool)
+      src
+      useFetchCargoVendor
+      cargoDeps
+      cargoHash
+      ;
+
+    buildInputs = [ fontconfig ];
+
+    cargoCFlags = [
+      "--package=hdr10plus"
+      "--frozen"
+      "--prefix=${placeholder "out"}"
+      "--includedir=${placeholder "dev"}/include"
+      "--pkgconfigdir=${placeholder "dev"}/lib/pkgconfig"
+      "--target=${stdenv.hostPlatform.rust.rustcTarget}"
     ];
 
-  configurePhase = ''
-    # let stdenv handle stripping
-    export "CARGO_PROFILE_''${cargoBuildType@U}_STRIP"=false
-
-    prependToVar cargoCFlags -j "$NIX_BUILD_CORES"
-  '';
-
-  buildPhase = ''
-    runHook preBuild
-
-    ${setEnv} cargo cbuild "''${cargoCFlags[@]}" "''${cargoCBuildFlags[@]}"
-
-    runHook postBuild
-  '';
-
-  checkPhase = ''
-    runHook preCheck
-
-    ${setEnv} cargo ctest "''${cargoCFlags[@]}" "''${cargoCTestFlags[@]}"
-
-    runHook postCheck
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    ${setEnv} cargo cinstall "''${cargoCFlags[@]}" "''${cargoCBuildFlags[@]}"
-
-    runHook postInstall
-  '';
-
-  passthru.tests = {
-    inherit hdr10plus_tool;
-  };
-
-  meta = {
-    description = "Library to work with HDR10+ in HEVC files";
-    homepage = "https://github.com/quietvoid/hdr10plus_tool";
-    changelog = "https://github.com/quietvoid/hdr10plus_tool/releases/tag/${hdr10plus_tool.version}";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ mvs ];
-    pkgConfigModules = [ "hdr10plus-rs" ];
-  };
-})
+    # mirror Cargo flags
+    cargoCBuildFlags =
+      optionals (finalAttrs.cargoBuildType != "debug") [
+        "--profile=${finalAttrs.cargoBuildType}"
+      ]
+      ++ optionals (finalAttrs.cargoBuildNoDefaultFeatures) [
+        "--no-default-features"
+      ]
+      ++ optionals (finalAttrs.cargoBuildFeatures != [ ]) [
+        "--features=${concatStringsSep "," finalAttrs.cargoBuildFeatures}"
+      ];
+
+    cargoCTestFlags =
+      optionals (finalAttrs.cargoCheckType != "debug") [
+        "--profile=${finalAttrs.cargoCheckType}"
+      ]
+      ++ optionals (finalAttrs.cargoCheckNoDefaultFeatures) [
+        "--no-default-features"
+      ]
+      ++ optionals (finalAttrs.cargoCheckFeatures != [ ]) [
+        "--features=${concatStringsSep "," finalAttrs.cargoCheckFeatures}"
+      ];
+
+    configurePhase = ''
+      # let stdenv handle stripping
+      export "CARGO_PROFILE_''${cargoBuildType@U}_STRIP"=false
+
+      prependToVar cargoCFlags -j "$NIX_BUILD_CORES"
+    '';
+
+    buildPhase = ''
+      runHook preBuild
+
+      ${setEnv} cargo cbuild "''${cargoCFlags[@]}" "''${cargoCBuildFlags[@]}"
+
+      runHook postBuild
+    '';
+
+    checkPhase = ''
+      runHook preCheck
+
+      ${setEnv} cargo ctest "''${cargoCFlags[@]}" "''${cargoCTestFlags[@]}"
+
+      runHook postCheck
+    '';
+
+    installPhase = ''
+      runHook preInstall
+
+      ${setEnv} cargo cinstall "''${cargoCFlags[@]}" "''${cargoCBuildFlags[@]}"
+
+      runHook postInstall
+    '';
+
+    passthru.tests = {
+      inherit hdr10plus_tool;
+    };
+
+    meta = {
+      description = "Library to work with HDR10+ in HEVC files";
+      homepage = "https://github.com/quietvoid/hdr10plus_tool";
+      changelog = "https://github.com/quietvoid/hdr10plus_tool/releases/tag/${hdr10plus_tool.version}";
+      license = lib.licenses.mit;
+      maintainers = with lib.maintainers; [ mvs ];
+      pkgConfigModules = [ "hdr10plus-rs" ];
+    };
+  })
