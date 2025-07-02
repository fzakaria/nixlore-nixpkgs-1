From: "Sean Behan" <codebam@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] claudia: init at unstable-2025-07-02
Date: Wed, 02 Jul 2025 20:22:54 +0000
Message-ID: <421898.patch.3b837021ecf4@nixpkgs.nixlore.dev>
In-Reply-To: <421898@nixpkgs.nixlore.dev>
References: <421898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421898/commits/3b837021ecf4192c943b7dec8aa4ac8d538e3dea
X-GitHub-Login: codebam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/claudia/package.nix | 126 ++++++++++++++++++++++++++++
 1 file changed, 126 insertions(+)
 create mode 100644 pkgs/by-name/cl/claudia/package.nix

diff --git a/pkgs/by-name/cl/claudia/package.nix b/pkgs/by-name/cl/claudia/package.nix
new file mode 100644
index 000000000000..5a96f345e4d7
--- /dev/null
+++ b/pkgs/by-name/cl/claudia/package.nix
@@ -0,0 +1,126 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  rustPlatform,
+  bun,
+  pkg-config,
+  webkitgtk_4_1,
+  gtk3,
+  libayatana-appindicator,
+  librsvg,
+  openssl,
+  xdotool,
+  libsoup_2_4,
+  dbus,
+  cargo,
+  rustc,
+  nodejs,
+  jq,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "claudia";
+  version = "0-unstable-2025-07-02";
+
+  src = fetchFromGitHub {
+    owner = "getAsterisk";
+    repo = "claudia";
+    rev = "f1377833b36ffde6fde49bf0d78a73e2c9972e4b";
+    hash = "sha256-Gms+sQwQBy4LcHv/KprXN2borhei/sI3FLdzARJYIYs=";
+  };
+
+  cargoRoot = "src-tauri";
+
+  cargoHash = "sha256-J4MFgXay8xUaAv0AXk+JhMwNZIYCUchJqWOSQ8Jw41s=";
+
+  bunDeps = stdenv.mkDerivation {
+    pname = "${pname}-bun-deps";
+    inherit src version;
+    nativeBuildInputs = [
+      bun
+      nodejs
+    ];
+
+    outputHashMode = "recursive";
+    outputHashAlgo = "sha256";
+    outputHash = "sha256-ciY5hWt2H8eVvlvbERuTTKodXsB4LoTkzZpl0I7dmsc=";
+
+    installPhase = ''
+      cp ${src}/bun.lock .
+      cp ${src}/package.json .
+      mkdir -p src-tauri
+      cp -r ${src}/src-tauri/* src-tauri/
+
+      bun install --frozen-lockfile
+      patchShebangs node_modules/.bin
+
+      mkdir -p $out
+      mv node_modules $out/
+    '';
+  };
+
+  nativeBuildInputs = [
+    rustPlatform.cargoSetupHook
+    bun
+    pkg-config
+    cargo
+    rustc
+    nodejs
+    jq
+  ];
+
+  buildInputs = [
+    webkitgtk_4_1
+    gtk3
+    libayatana-appindicator
+    librsvg
+    openssl
+    xdotool
+    libsoup_2_4
+    dbus
+  ];
+
+  preBuild = ''
+    ln -s ${bunDeps}/node_modules ./node_modules
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    # this prevents the tauri cli from running beforeBuildCommand
+    jq '.build.beforeBuildCommand = ""' src-tauri/tauri.conf.json > src-tauri/tauri.conf.json.tmp
+    mv src-tauri/tauri.conf.json.tmp src-tauri/tauri.conf.json
+
+    node ./node_modules/.bin/tsc
+    node ./node_modules/.bin/vite build
+
+    node ./node_modules/.bin/tauri build --no-bundle
+
+    runHook postBuild
+  '';
+
+  checkPhase = ''
+    runHook preCheck
+
+    cd src-tauri
+    cargo test $cargoCheckFlags
+
+    runHook postCheck
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin
+    install -Dm755 target/release/claudia $out/bin/claudia
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Powerful GUI app and Toolkit for Claude Code";
+    homepage = "https://github.com/getAsterisk/claudia";
+    license = lib.licenses.agpl3Only;
+    maintainers = [ lib.maintainers.codebam ];
+    platforms = lib.platforms.linux;
+  };
+}
