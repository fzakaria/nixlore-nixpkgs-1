From: "initialencounter" <2911583893@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] easytier-gui: init at 2.3.0
Date: Mon, 02 Jun 2025 15:15:20 +0000
Message-ID: <413257.patch.d86e19a64345@nixpkgs.nixlore.dev>
In-Reply-To: <413257@nixpkgs.nixlore.dev>
References: <413257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413257/commits/d86e19a64345eba4d7a7fbc94ffad38421edce78
X-GitHub-Login: initialencounter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ea/easytier-gui/package.nix   | 67 ++++++++++++++++++++
 pkgs/by-name/ea/easytier-gui/unwrapped.nix | 71 ++++++++++++++++++++++
 2 files changed, 138 insertions(+)
 create mode 100644 pkgs/by-name/ea/easytier-gui/package.nix
 create mode 100644 pkgs/by-name/ea/easytier-gui/unwrapped.nix

diff --git a/pkgs/by-name/ea/easytier-gui/package.nix b/pkgs/by-name/ea/easytier-gui/package.nix
new file mode 100644
index 000000000000..3d4382fa93ca
--- /dev/null
+++ b/pkgs/by-name/ea/easytier-gui/package.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  callPackage,
+  fetchFromGitHub,
+  stdenv,
+  wrapGAppsHook3,
+}:
+let
+  pname = "easytier-gui";
+  version = "2.3.0";
+
+  src = fetchFromGitHub {
+    owner = "EasyTier";
+    repo = "EasyTier";
+    tag = "v${version}";
+    hash = "sha256-F///8C7lyJZj5+u80nauDdrPFrEE40s0DeNzQeblImw=";
+  };
+
+  pnpm-hash = "sha256-eXMIa1EzS5E6nAYxQgq2G3J+diw+EFVGA+RKmdwQwFY=";
+  vendor-hash = "sha256-f64tOU8AKC14tqX9Q3MLa7/pmIuI4FeFGOct8ZTAe+k=";
+
+  unwrapped = callPackage ./unwrapped.nix {
+    inherit
+      pname
+      version
+      src
+      pnpm-hash
+      vendor-hash
+      meta
+      ;
+  };
+  meta = {
+    description = "EasyTier GUI based on tauri";
+    homepage = "https://github.com/EasyTier/EasyTier";
+    changelog = "https://github.com/EasyTier/EasyTier/releases/tag/v${version}";
+    longDescription = ''
+      EasyTier GUI based on tauri.
+      EasyTier is a simple, safe and decentralized VPN networking solution implemented
+      with the Rust language and Tokio framework.
+    '';
+    license = lib.licenses.asl20;
+    mainProgram = "easytier-gui";
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ initialencounter ];
+  };
+in
+stdenv.mkDerivation {
+  inherit
+    pname
+    src
+    version
+    meta
+    ;
+
+  nativeBuildInputs = [
+    wrapGAppsHook3
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/{bin,share}
+    cp -r ${unwrapped}/share/* $out/share
+    cp -r ${unwrapped}/bin/easytier-gui $out/bin/easytier-gui
+    runHook postInstall
+  '';
+}
diff --git a/pkgs/by-name/ea/easytier-gui/unwrapped.nix b/pkgs/by-name/ea/easytier-gui/unwrapped.nix
new file mode 100644
index 000000000000..783514c97608
--- /dev/null
+++ b/pkgs/by-name/ea/easytier-gui/unwrapped.nix
@@ -0,0 +1,71 @@
+{
+  pname,
+  version,
+  src,
+  meta,
+  pnpm-hash,
+  vendor-hash,
+  rustPlatform,
+  cargo-tauri,
+  nodejs,
+  pkg-config,
+  pnpm_9,
+  protobuf,
+  llvmPackages,
+  libayatana-appindicator,
+  libsoup_2_4,
+  openssl,
+  webkitgtk_4_1,
+}:
+rustPlatform.buildRustPackage {
+  inherit version src meta;
+  pname = "${pname}-unwrapped";
+
+  cargoRoot = ".";
+  buildAndTestSubdir = "easytier-gui/src-tauri";
+
+  useFetchCargoVendor = true;
+  cargoHash = vendor-hash;
+
+  pnpmDeps = pnpm_9.fetchDeps {
+    inherit pname version src;
+    hash = pnpm-hash;
+  };
+
+  env = {
+    OPENSSL_NO_VENDOR = 1;
+  };
+
+  postPatch = ''
+    substituteInPlace $cargoDepsCopy/libappindicator-sys-*/src/lib.rs \
+      --replace-fail "libayatana-appindicator3.so.1" "${libayatana-appindicator}/lib/libayatana-appindicator3.so.1"
+
+    # Update the build command of Tauri in pnpm workspace to recursively build
+    substituteInPlace easytier-gui/src-tauri/tauri.conf.json \
+      --replace-fail "pnpm build" "pnpm -r build"
+
+    # this file tries to override the linker used when compiling for certain platforms
+    rm .cargo/config.toml
+  '';
+
+  nativeBuildInputs = [
+    cargo-tauri.hook
+    nodejs
+    pkg-config
+    pnpm_9.configHook
+    llvmPackages.libclang
+    protobuf
+    rustPlatform.bindgenHook
+  ];
+
+  LIBCLANG_PATH = "${llvmPackages.libclang.lib}/lib";
+
+  doCheck = false; # tests failed due to heavy rely on network
+
+  buildInputs = [
+    libayatana-appindicator
+    libsoup_2_4
+    openssl
+    webkitgtk_4_1
+  ];
+}
