From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] hdr10plus: init at version 2.1.3
Date: Fri, 14 Mar 2025 20:46:06 +0000
Message-ID: <389935.patch.48c0b3340d56@nixpkgs.nixlore.dev>
In-Reply-To: <389935@nixpkgs.nixlore.dev>
References: <389935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389935/commits/48c0b3340d56cc3889a6d81f76214a6d0e717c62
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hd/hdr10plus/package.nix | 111 ++++++++++++++++++++++++++
 1 file changed, 111 insertions(+)
 create mode 100644 pkgs/by-name/hd/hdr10plus/package.nix

diff --git a/pkgs/by-name/hd/hdr10plus/package.nix b/pkgs/by-name/hd/hdr10plus/package.nix
new file mode 100644
index 000000000000..675e5247256b
--- /dev/null
+++ b/pkgs/by-name/hd/hdr10plus/package.nix
@@ -0,0 +1,111 @@
+{
+  lib,
+  stdenv,
+  rust,
+  rustPlatform,
+  hdr10plus_tool,
+  cargo-c,
+  fontconfig,
+}:
+
+let
+  inherit (lib) optionals concatStringsSep;
+  inherit (rust.envVars) setEnv;
+in
+rustPlatform.buildRustPackage (finalAttrs: {
+  __structuredAttrs = true;
+
+  pname = "hdr10plus";
+  version = "2.1.3";
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  inherit (hdr10plus_tool)
+    src
+    useFetchCargoVendor
+    cargoDeps
+    cargoHash
+    ;
+
+  nativeBuildInputs = [ cargo-c ];
+  buildInputs = [ fontconfig ];
+
+  cargoCFlags = [
+    "--package=hdr10plus"
+    "--frozen"
+    "--prefix=${placeholder "out"}"
+    "--includedir=${placeholder "dev"}/include"
+    "--pkgconfigdir=${placeholder "dev"}/lib/pkgconfig"
+    "--target=${stdenv.hostPlatform.rust.rustcTarget}"
+  ];
+
+  # mirror Cargo flags
+  cargoCBuildFlags =
+    optionals (finalAttrs.cargoBuildType != "debug") [
+      "--profile=${finalAttrs.cargoBuildType}"
+    ]
+    ++ optionals (finalAttrs.cargoBuildNoDefaultFeatures) [
+      "--no-default-features"
+    ]
+    ++ optionals (finalAttrs.cargoBuildFeatures != [ ]) [
+      "--features=${concatStringsSep "," finalAttrs.cargoBuildFeatures}"
+    ];
+
+  cargoCTestFlags =
+    optionals (finalAttrs.cargoCheckType != "debug") [
+      "--profile=${finalAttrs.cargoCheckType}"
+    ]
+    ++ optionals (finalAttrs.cargoCheckNoDefaultFeatures) [
+      "--no-default-features"
+    ]
+    ++ optionals (finalAttrs.cargoCheckFeatures != [ ]) [
+      "--features=${concatStringsSep "," finalAttrs.cargoCheckFeatures}"
+    ];
+
+  configurePhase = ''
+    # let stdenv handle stripping
+    export "CARGO_PROFILE_''${cargoBuildType@U}_STRIP"=false
+
+    prependToVar cargoCFlags -j "$NIX_BUILD_CORES"
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    ${setEnv} cargo cbuild "''${cargoCFlags[@]}" "''${cargoCBuildFlags[@]}"
+
+    runHook postBuild
+  '';
+
+  checkPhase = ''
+    runHook preCheck
+
+    ${setEnv} cargo ctest "''${cargoCFlags[@]}" "''${cargoCTestFlags[@]}"
+
+    runHook postCheck
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    ${setEnv} cargo cinstall "''${cargoCFlags[@]}" "''${cargoCBuildFlags[@]}"
+
+    runHook postInstall
+  '';
+
+  passthru.tests = {
+    inherit hdr10plus_tool;
+  };
+
+  meta = {
+    description = "Library to work with HDR10+ in HEVC files";
+    homepage = "https://github.com/quietvoid/hdr10plus_tool";
+    changelog = "https://github.com/quietvoid/hdr10plus_tool/releases/tag/${hdr10plus_tool.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ mvs ];
+    pkgConfigModules = [ "hdr10plus-rs" ];
+  };
+})
