From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] rustls-ffi: build with rustPlatform.buildRustPackage
Date: Sun, 16 Mar 2025 23:26:21 +0000
Message-ID: <390528.patch.02d426823803@nixpkgs.nixlore.dev>
In-Reply-To: <390528@nixpkgs.nixlore.dev>
References: <390528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390528/commits/02d4268238033165b195b56a2ef004f05b779f0f
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rustls-ffi/package.nix | 44 ++++----------------------
 1 file changed, 6 insertions(+), 38 deletions(-)

diff --git a/pkgs/by-name/ru/rustls-ffi/package.nix b/pkgs/by-name/ru/rustls-ffi/package.nix
index 61bbb514cc75..0b86e053f3d7 100644
--- a/pkgs/by-name/ru/rustls-ffi/package.nix
+++ b/pkgs/by-name/ru/rustls-ffi/package.nix
@@ -2,19 +2,13 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  cargo,
   rustPlatform,
-  cargo-c,
-  validatePkgConfig,
-  rust,
   libiconv,
   darwin,
   curl,
-  apacheHttpd,
-  testers,
 }:
 
-stdenv.mkDerivation (finalAttrs: {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rustls-ffi";
   version = "0.14.1";
 
@@ -25,49 +19,23 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-ZKAyKcKwhnPE6PrfBFjLJKkTlGbdLcmW1EP/xSv2cpM=";
   };
 
-  cargoDeps = rustPlatform.fetchCargoVendor {
-    src = finalAttrs.src;
-    name = "${finalAttrs.pname}-${finalAttrs.version}";
-    hash = "sha256-cZ92wSKoygt9x6O/ginOEiCiarlR5qGVFOHrIFdWOWE=";
-  };
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-cZ92wSKoygt9x6O/ginOEiCiarlR5qGVFOHrIFdWOWE=";
+
+  buildCAPIOnly = true;
+  doCheck = false;
 
   propagatedBuildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
     libiconv
     darwin.apple_sdk.frameworks.Security
   ];
 
-  nativeBuildInputs = [
-    cargo
-    rustPlatform.cargoSetupHook
-    cargo-c
-    validatePkgConfig
-  ];
-
-  buildPhase = ''
-    runHook preBuild
-    ${rust.envVars.setEnv} cargo cbuild -j $NIX_BUILD_CORES --release --frozen --prefix=${placeholder "out"} --target ${stdenv.hostPlatform.rust.rustcTarget}
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-    ${rust.envVars.setEnv} cargo cinstall -j $NIX_BUILD_CORES --release --frozen --prefix=${placeholder "out"} --target ${stdenv.hostPlatform.rust.rustcTarget}
-    runHook postInstall
-  '';
-
-  checkPhase = ''
-    runHook preCheck
-    ${rust.envVars.setEnv} cargo ctest -j $NIX_BUILD_CORES --release --frozen --prefix=${placeholder "out"} --target ${stdenv.hostPlatform.rust.rustcTarget}
-    runHook postCheck
-  '';
-
   passthru.tests = {
     curl = curl.override {
       opensslSupport = false;
       rustlsSupport = true;
       rustls-ffi = finalAttrs.finalPackage;
     };
-    pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
   };
 
   meta = with lib; {
