From: "winston" <hey@winston.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] tree-sitter: add wasm feature
Date: Mon, 31 Mar 2025 11:02:00 +0000
Message-ID: <394870.patch.da62396d13ea@nixpkgs.nixlore.dev>
In-Reply-To: <394870@nixpkgs.nixlore.dev>
References: <394870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394870/commits/da62396d13ea0ca74bcbe76a9f081fe32553f488
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/parsing/tree-sitter/default.nix     | 31 ++++++++++++++++++-
 1 file changed, 30 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/parsing/tree-sitter/default.nix b/pkgs/development/tools/parsing/tree-sitter/default.nix
index 69f72f57d4e2..f6c490419614 100644
--- a/pkgs/development/tools/parsing/tree-sitter/default.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/default.nix
@@ -15,8 +15,11 @@
   substitute,
   installShellFiles,
   buildPackages,
+  cmake,
+  wasmtime_29,
   enableShared ? !stdenv.hostPlatform.isStatic,
   enableStatic ? stdenv.hostPlatform.isStatic,
+  wasmSupport ? true,
   webUISupport ? false,
   extraGrammars ? { },
 
@@ -165,7 +168,6 @@ let
     );
 
   allGrammars = builtins.attrValues builtGrammars;
-
 in
 rustPlatform.buildRustPackage {
   pname = "tree-sitter";
@@ -173,15 +175,23 @@ rustPlatform.buildRustPackage {
 
   cargoHash = "sha256-4R5Y9yancbg/w3PhACtsWq0+gieUd2j8YnmEj/5eqkg=";
 
+  cargoBuildFeatures = lib.optionals wasmSupport [ "wasm" ];
+
   buildInputs = [
     installShellFiles
   ]
+  ++ lib.optionals wasmSupport [
+    wasmtime_29
+  ]
   ++ lib.optionals webUISupport [
     openssl
   ];
   nativeBuildInputs = [
     which
   ]
+  ++ lib.optionals wasmSupport [
+    cmake
+  ]
   ++ lib.optionals webUISupport [
     emscripten
     pkg-config
@@ -198,6 +208,20 @@ rustPlatform.buildRustPackage {
         --replace-fail 'let emcc_name = if cfg!(windows) { "emcc.bat" } else { "emcc" };' 'let emcc_name = "${lib.getExe' emscripten "emcc"}";'
   '';
 
+  cmakeDir = lib.optionalString wasmSupport "../lib";
+  cmakeFlags = lib.optionals wasmSupport [
+    (lib.cmakeBool "TREE_SITTER_FEATURE_WASM" true)
+    # these are needed so we don't need to patch https://github.com/tree-sitter/tree-sitter/blob/v0.25.3/lib/tree-sitter.pc.in#L1-L3
+    (lib.cmakeFeature "CMAKE_INSTALL_INCLUDEDIR" "include")
+    (lib.cmakeFeature "CMAKE_INSTALL_LIBDIR" "lib")
+  ];
+
+  # cmakeConfigurePhase already runs preConfigure & postConfigure
+  configurePhase = lib.optionalString wasmSupport ''
+    runHook cmakeConfigurePhase
+    cd ..
+  '';
+
   # Compile web assembly with emscripten. The --debug flag prevents us from
   # minifying the JavaScript; passing it allows us to side-step more Node
   # JS dependencies for installation.
@@ -207,8 +231,13 @@ rustPlatform.buildRustPackage {
     cargo run --package xtask -- build-wasm --debug
   '';
 
+  postBuild = lib.optionalString wasmSupport ''
+    cmake --build $cmakeBuildDir
+  '';
+
   postInstall = ''
     PREFIX=$out make install
+    ${lib.optionalString wasmSupport "cmake --install $cmakeBuildDir"}
     ${lib.optionalString (!enableShared) "rm $out/lib/*.so{,.*}"}
     ${lib.optionalString (!enableStatic) "rm $out/lib/*.a"}
   ''
