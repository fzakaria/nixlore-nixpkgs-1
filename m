From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] graphite-editor: init at 0-unstable-2025-06-09
Date: Thu, 12 Jun 2025 13:00:49 +0000
Message-ID: <416137.patch.aa4a77d730f9@nixpkgs.nixlore.dev>
In-Reply-To: <416137@nixpkgs.nixlore.dev>
References: <416137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416137/commits/aa4a77d730f9351a0b367541f10676fffa69a792
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/graphite-editor/package.nix | 94 +++++++++++++++++++++
 1 file changed, 94 insertions(+)
 create mode 100644 pkgs/by-name/gr/graphite-editor/package.nix

diff --git a/pkgs/by-name/gr/graphite-editor/package.nix b/pkgs/by-name/gr/graphite-editor/package.nix
new file mode 100644
index 000000000000..893d8867af50
--- /dev/null
+++ b/pkgs/by-name/gr/graphite-editor/package.nix
@@ -0,0 +1,94 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  fetchNpmDeps,
+  npmHooks,
+
+  binaryen,
+  cargo-about,
+  cargo-tauri,
+  nodejs,
+  pkg-config,
+  rustc,
+  wasm-bindgen-cli_0_2_100,
+  wasm-pack,
+  wrapGAppsHook4,
+
+  glib,
+  gtk3,
+  glib-networking,
+  libsoup_3,
+  openssl,
+  webkitgtk_4_1,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "graphite-editor";
+  version = "0-unstable-2025-06-09";
+
+  src = fetchFromGitHub {
+    owner = "GraphiteEditor";
+    repo = "Graphite";
+    rev = "5c8cd9a927c60c5348c32ac08fd7501c6aabbf05";
+    hash = "sha256-TRNifCuuAVSWohQLO8PjLlI4uwdHLtQu4Cc5BW1ZijI=";
+  };
+
+  env.npmDeps = fetchNpmDeps {
+    name = "${finalAttrs.pname}-${finalAttrs.version}-npm-deps";
+    src = "${finalAttrs.src}/frontend";
+    hash = "sha256-XXD04aIPasjHtdOE/mcQ7TocRlSfzHGLiYNFWOPHVrM=";
+  };
+
+  buildAndTestSubdir = "frontend/src-tauri";
+
+  cargoHash = "sha256-ni2cHhGv5CVIP+mB56bZFWAA1qUjb8G7pd0+9FcujeA=";
+
+  nativeBuildInputs = [
+    pkg-config
+    cargo-tauri.hook
+    rustc.llvmPackages.lld
+    wasm-bindgen-cli_0_2_100
+    wrapGAppsHook4
+
+    # frontend/ui
+    cargo-about
+    binaryen # wasm-opt
+    rustc # cargo metadata
+    nodejs
+    wasm-pack
+  ];
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    glib # gio-2.0
+    glib-networking # networking required to fetch fonts remotely
+    gtk3 # gdk-3.0
+    libsoup_3 # libsoup-3.0
+    openssl
+    webkitgtk_4_1 # javascriptcoregtk-4.1 webkit2gtk-4.1
+  ];
+
+  postPatch = ''
+    (
+      local postPatchHooks=() # written to by npmConfigHook
+      source ${npmHooks.npmConfigHook}/nix-support/setup-hook
+      npmRoot=frontend npmDeps=$npmDeps npmConfigHook
+    )
+  '';
+
+  preBuild = ''
+    export HOME=$(mktemp -d)
+    (
+      cd frontend
+      npm run build
+    )
+  '';
+
+  meta = {
+    description = "2D vector & raster editor that melds traditional layers & tools with a modern node-based, non-destructive, procedural workflow";
+    homepage = "https://github.com/GraphiteEditor/Graphite";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ jk ];
+    mainProgram = "Graphite";
+  };
+})
