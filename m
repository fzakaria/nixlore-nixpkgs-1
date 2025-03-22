From: "emaryn" <197520219+emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yaak: build from source
Date: Sat, 22 Mar 2025 16:19:35 +0000
Message-ID: <392141.patch.6adbdf8fc1c7@nixpkgs.nixlore.dev>
In-Reply-To: <392141@nixpkgs.nixlore.dev>
References: <392141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392141/commits/6adbdf8fc1c722d6e153c9a409fdf8d3a0381b7a
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yaak/package.nix | 110 ++++++++++++++++++++++++++-----
 1 file changed, 92 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/ya/yaak/package.nix b/pkgs/by-name/ya/yaak/package.nix
index 22145d3ff6e8..5ac65e3922ae 100644
--- a/pkgs/by-name/ya/yaak/package.nix
+++ b/pkgs/by-name/ya/yaak/package.nix
@@ -1,38 +1,112 @@
 {
-  appimageTools,
-  fetchurl,
   lib,
+  rustPlatform,
+  cargo-tauri,
+  npmHooks,
+  fetchFromGitHub,
+  fetchNpmDeps,
+  pkg-config,
+  python3,
+  nodejs,
+  webkitgtk_4_1,
+  glib,
+  gtk3,
+  libsoup_2_4,
+  openssl,
+  pango,
+  cairo,
+  pixman,
+  protobuf,
+  perl,
+  makeWrapper,
+  nix-update-script,
 }:
-appimageTools.wrapType2 rec {
+
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "yaak";
   version = "2025.1.2";
 
-  src = fetchurl {
-    url = "https://github.com/mountain-loop/yaak/releases/download/v${version}/${pname}_${version}_amd64.AppImage";
-    hash = "sha256-daUB2BW0y+6TYL6V591Yx/9JtgLdyuKEhCPjfG5L4WQ=";
+  src = fetchFromGitHub {
+    owner = "mountain-loop";
+    repo = "yaak";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-gD6gp7Qtf162zpRY0b3+g98GSH2aY07s2Auv4+lmbXQ=";
   };
 
-  contents = appimageTools.extract {
-    inherit pname version src;
-    postExtract = ''
-      substituteInPlace $out/yaak.desktop --replace-fail 'yaak-app' 'yaak'
-    '';
+  npmDeps = fetchNpmDeps {
+    inherit (finalAttrs) src;
+    hash = "sha256-4D7ETUOLixpFB4luqQlwkGR/C6Ke6+ZmPg3dKKkrw7c=";
   };
 
-  extraInstallCommands = ''
-    install -Dm444 ${contents}/yaak.desktop $out/share/applications/yaak.desktop
-    for size in "32x32" "128x128" "256x256@2"; do
-      install -Dm444 ${contents}/usr/share/icons/hicolor/$size/apps/yaak-app.png $out/share/icons/hicolor/$size/apps/yaak.png
-    done
+  useFetchCargoVendor = true;
+
+  cargoHash = "sha256-YxOSfSyn+gUsw0HeKrkXZg568X9CAY1UWKnGHHWCC78=";
+
+  cargoRoot = "src-tauri";
+
+  nativeBuildInputs = [
+    cargo-tauri.hook
+    npmHooks.npmConfigHook
+    pkg-config
+    nodejs
+    python3
+    protobuf
+    perl
+    makeWrapper
+  ];
+
+  buildInputs = [
+    glib
+    gtk3
+    openssl
+    libsoup_2_4
+    webkitgtk_4_1
+    pango
+    cairo
+    pixman
+  ];
+
+  env.ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
+
+  postPatch = ''
+    substituteInPlace src-tauri/tauri.conf.json \
+      --replace-fail '"createUpdaterArtifacts": "v1Compatible"' '"createUpdaterArtifacts": false'
+    substituteInPlace package.json \
+      --replace-fail '"bootstrap:vendor-node": "node scripts/vendor-node.cjs",' "" \
+      --replace-fail '"bootstrap:vendor-protoc": "node scripts/vendor-protoc.cjs",' ""
   '';
 
+  preBuild = ''
+    mkdir -p src-tauri/vendored/node
+    ln -s ${nodejs}/bin/node src-tauri/vendored/node/yaaknode-x86_64-unknown-linux-gnu
+    mkdir -p src-tauri/vendored/protoc
+    ln -s ${protobuf}/bin/protoc src-tauri/vendored/protoc/yaakprotoc-x86_64-unknown-linux-gnu
+    ln -s ${protobuf}/include src-tauri/vendored/protoc/include
+  '';
+
+  # Permission denied (os error 13)
+  # write to src-tauri/vendored/protoc/include
+  doCheck = false;
+
+  preInstall = "pushd src-tauri";
+
+  postInstall = "popd";
+
+  postFixup = ''
+    wrapProgram $out/bin/yaak-app \
+      --inherit-argv0 \
+      --set-default WEBKIT_DISABLE_DMABUF_RENDERER 1
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Desktop API client for organizing and executing REST, GraphQL, and gRPC requests";
     homepage = "https://yaak.app/";
+    changelog = "https://github.com/mountain-loop/yaak/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ redyf ];
     mainProgram = "yaak";
     platforms = [ "x86_64-linux" ];
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
   };
-}
+})
