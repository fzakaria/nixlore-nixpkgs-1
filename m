From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] signal-desktop-source: build libsignal from source
Date: Mon, 10 Mar 2025 01:41:06 +0000
Message-ID: <388586.patch.57c8ceab9d3d@nixpkgs.nixlore.dev>
In-Reply-To: <388586@nixpkgs.nixlore.dev>
References: <388586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388586/commits/57c8ceab9d3d7b83d8985e13411f0a61d16acb32
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../signal-desktop-source/libsignal-node.nix  | 87 +++++++++++++++++++
 .../si/signal-desktop-source/package.nix      |  8 +-
 2 files changed, 93 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/si/signal-desktop-source/libsignal-node.nix

diff --git a/pkgs/by-name/si/signal-desktop-source/libsignal-node.nix b/pkgs/by-name/si/signal-desktop-source/libsignal-node.nix
new file mode 100644
index 000000000000..5f07a3457af6
--- /dev/null
+++ b/pkgs/by-name/si/signal-desktop-source/libsignal-node.nix
@@ -0,0 +1,87 @@
+{
+  stdenv,
+  rustPlatform,
+  fetchNpmDeps,
+  npmHooks,
+  protobuf,
+  clang,
+  gitMinimal,
+  cmake,
+  boringssl,
+  runCommand,
+  fetchFromGitHub,
+  python3,
+  nodejs,
+
+}:
+let
+  # boring-sys expects the static libraries in build/ instead of lib/
+  boringssl-wrapper = runCommand "boringssl-wrapper" { } ''
+    mkdir $out
+    cd $out
+    ln -s ${boringssl.out}/lib build
+    ln -s ${boringssl.dev}/include include
+  '';
+in
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "libsignal-node";
+  version = "0.67.0";
+
+  src = fetchFromGitHub {
+    owner = "signalapp";
+    repo = "libsignal";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Cwra5o9g2+M3dboQUuBikRWyaydL/CGwOfJbImsFRoI=";
+  };
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-KVt4ESHaHDtD+pcaMMG/DMMznYGpWleEf7uTZB45Ud0=";
+
+  npmRoot = "node";
+  npmDeps = fetchNpmDeps {
+    name = "${finalAttrs.pname}-npm-deps";
+    inherit (finalAttrs) version src;
+    sourceRoot = "${finalAttrs.src.name}/${finalAttrs.npmRoot}";
+    hash = "sha256-TXRZFfdl86PLJ1FWOkTcXjbx8aZV7gEvs22Pu8b5uFU=";
+  };
+
+  nativeBuildInputs = [
+    python3
+    protobuf
+    nodejs
+    clang
+    gitMinimal
+    cmake
+    npmHooks.npmConfigHook
+    rustPlatform.bindgenHook
+  ];
+  env.BORING_BSSL_PATH = "${boringssl-wrapper}";
+  env.NIX_LDFLAGS = if stdenv.hostPlatform.isDarwin then "-lc++" else "-lstdc++";
+
+  patchPhase = ''
+    runHook prePatch
+
+    substituteInPlace node/binding.gyp \
+      --replace-fail "'--out-dir', '<(PRODUCT_DIR)/'," \
+                     "'--out-dir', '$out/lib/<(NODE_OS_NAME)-<(target_arch)/'," \
+      --replace-fail "'target_name': 'libsignal_client_<(NODE_OS_NAME)_<(target_arch).node'," \
+                     "'target_name': '@signalapp+libsignal-client',"
+
+    substituteInPlace node/build_node_bridge.py \
+      --replace-fail "dst_base = 'libsignal_client_%s_%s' % (node_os_name, node_arch)" \
+                     "dst_base = '@signalapp+libsignal-client'"
+
+    runHook postPatch
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    pushd node
+    npx node-gyp rebuild
+    popd
+
+    runHook postBuild
+  '';
+
+  dontCargoInstall = true;
+})
diff --git a/pkgs/by-name/si/signal-desktop-source/package.nix b/pkgs/by-name/si/signal-desktop-source/package.nix
index be275433cdfa..96e4a9035525 100644
--- a/pkgs/by-name/si/signal-desktop-source/package.nix
+++ b/pkgs/by-name/si/signal-desktop-source/package.nix
@@ -29,6 +29,7 @@ let
   '';
 
   sqlcipher-signal-extension = callPackage ./sqlcipher-signal-extension.nix { };
+  libsignal-node = callPackage ./libsignal-node.nix { inherit nodejs; };
 
   ringrtc = stdenv.mkDerivation (finalAttrs: {
     pname = "ringrtc-bin";
@@ -71,6 +72,7 @@ let
       runHook postInstall
     '';
   });
+
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "signal-desktop-source";
@@ -122,6 +124,9 @@ stdenv.mkDerivation (finalAttrs: {
     cp ${sqlcipher-signal-extension}/share/sqlite3.gyp node_modules/@signalapp/better-sqlite3/deps/sqlite3.gyp
 
     cp -r ${ringrtc} node_modules/@signalapp/ringrtc/build
+
+    rm -fr node_modules/@signalapp/libsignal-client/prebuilds
+    cp -r ${libsignal-node}/lib node_modules/@signalapp/libsignal-client/prebuilds
   '';
 
   buildPhase = ''
@@ -183,7 +188,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   passthru = {
-    inherit sqlcipher-signal-extension;
+    inherit sqlcipher-signal-extension libsignal-node;
   };
 
   meta = {
@@ -215,7 +220,6 @@ stdenv.mkDerivation (finalAttrs: {
       fromSource
 
       # ringrtc
-      # node_modules/@signalapp/libsignal-client/prebuilds/
       binaryNativeCode
     ];
   };
