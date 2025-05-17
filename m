From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tyx: init at 0.1.12
Date: Sat, 17 May 2025 11:50:07 +0000
Message-ID: <407905.patch.594629961070@nixpkgs.nixlore.dev>
In-Reply-To: <407905@nixpkgs.nixlore.dev>
References: <407905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407905/commits/594629961070b5fd1793b1204ce125db94dcacde
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tyx/0001-fix-duplicate-typst-macros.patch |  22 ++++
 pkgs/by-name/ty/tyx/package.nix               | 104 ++++++++++++++++++
 pkgs/by-name/ty/tyx/pin.json                  |   9 ++
 3 files changed, 135 insertions(+)
 create mode 100644 pkgs/by-name/ty/tyx/0001-fix-duplicate-typst-macros.patch
 create mode 100644 pkgs/by-name/ty/tyx/package.nix
 create mode 100644 pkgs/by-name/ty/tyx/pin.json

diff --git a/pkgs/by-name/ty/tyx/0001-fix-duplicate-typst-macros.patch b/pkgs/by-name/ty/tyx/0001-fix-duplicate-typst-macros.patch
new file mode 100644
index 000000000000..364c57a2e2d6
--- /dev/null
+++ b/pkgs/by-name/ty/tyx/0001-fix-duplicate-typst-macros.patch
@@ -0,0 +1,22 @@
+diff --git a/Cargo.lock b/Cargo.lock
+index d0bd77f..43d3cfb 100644
+--- a/Cargo.lock
++++ b/Cargo.lock
+@@ -6186,17 +6186,6 @@ dependencies = [
+  "syn 2.0.101",
+ ]
+ 
+-[[package]]
+-name = "typst-macros"
+-version = "0.13.1"
+-source = "git+https://github.com/Myriad-Dreamin/typst.git?tag=tinymist%2Fv0.13.10#946ea31fb554bcf62e3215f64ddda87d70b026af"
+-dependencies = [
+- "heck 0.5.0",
+- "proc-macro2",
+- "quote",
+- "syn 2.0.101",
+-]
+-
+ [[package]]
+ name = "typst-pdf"
+ version = "0.13.1"
diff --git a/pkgs/by-name/ty/tyx/package.nix b/pkgs/by-name/ty/tyx/package.nix
new file mode 100644
index 000000000000..54ca1b6f08e3
--- /dev/null
+++ b/pkgs/by-name/ty/tyx/package.nix
@@ -0,0 +1,104 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+
+  fetchNpmDeps,
+
+  # nativeBuildInputs
+  cargo-tauri,
+  bun,
+  pkg-config,
+  wrapGAppsHook4,
+
+  # buildInputs
+  gtk3,
+  gobject-introspection,
+  webkitgtk_4_1,
+}:
+
+let
+  pin = lib.importJSON ./pin.json;
+
+  src = fetchFromGitHub {
+    owner = "tyx-editor";
+    repo = "TyX";
+    tag = "v${pin.version}";
+    hash = pin.srcHash;
+  };
+
+  node_modules = stdenv.mkDerivation {
+    pname = "tyx-node_modules";
+    inherit src;
+    version = pin.version;
+    impureEnvVars = lib.fetchers.proxyImpureEnvVars ++ [
+      "GIT_PROXY_COMMAND"
+      "SOCKS_SERVER"
+    ];
+    nativeBuildInputs = [ bun ];
+    dontConfigure = true;
+    buildPhase = ''
+      bun install --no-progress --frozen-lockfile
+    '';
+    installPhase = ''
+      mkdir -p $out/node_modules
+
+      cp -R ./node_modules $out
+    '';
+    outputHash = pin."${stdenv.system}";
+    outputHashAlgo = "sha256";
+    outputHashMode = "recursive";
+  };
+in
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "tyx";
+  inherit (pin) version;
+  inherit src;
+
+  cargoPatches = [
+    ./0001-fix-duplicate-typst-macros.patch
+  ];
+
+  fetchCargoVendor = true;
+  inherit (pin) cargoHash;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+
+    ln -s ${node_modules}/node_modules $out
+    cp -R ./* $out
+
+    # bun is referenced naked in the package.json generated script
+    makeBinaryWrapper ${lib.getExe bun} $out/bin/tyx \
+      --prefix PATH : ${lib.makeBinPath [ bun ]} \
+      --add-flags "run --prefer-offline --no-install --cwd $out ./src/app.ts"
+
+    runHook postInstall
+  '';
+
+  nativeBuildInputs = [
+    cargo-tauri.hook
+
+    bun
+
+    pkg-config
+    wrapGAppsHook4
+  ];
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    gobject-introspection
+    gtk3
+    webkitgtk_4_1 # javascriptcoregtk
+  ];
+
+  meta = {
+    description = "A LyX-like experience rewritten for Typst and the modern era";
+    homepage = "https://github.com/tyx-editor/TyX";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+    mainProgram = "tyx";
+  };
+})
diff --git a/pkgs/by-name/ty/tyx/pin.json b/pkgs/by-name/ty/tyx/pin.json
new file mode 100644
index 000000000000..27421cef40b7
--- /dev/null
+++ b/pkgs/by-name/ty/tyx/pin.json
@@ -0,0 +1,9 @@
+{
+  "version": "0.1.12",
+  "srcHash": "sha256-B6/MJ8+K3bd41/2fz4smaEFmJoPVeoryvFOTGEGR4c4=",
+  "cargoHash": "sha256-tnQSANMa1Q1d/7PWfKmJ9VIT4o1AWcq1l+UdotoOVtI=",
+  "x86_64-linux": "sha256-JYtaGY3SBnuB80p6aj0UTRs6jXvRc9By62cXZR974bg=",
+  "x86_64-darwin": "",
+  "aarch64-darwin": "",
+  "aarch64-linux": ""
+}
