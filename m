From: "Taufik Hidayat" <tfkhdyt@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] minipom: init at 0.9.4
Date: Thu, 01 Aug 2024 08:21:23 +0000
Message-ID: <331478.patch.b9bf5190579f@nixpkgs.nixlore.dev>
In-Reply-To: <331478@nixpkgs.nixlore.dev>
References: <331478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331478/commits/b9bf5190579f22f79fae514bc474e4a19a28ceb5
X-GitHub-Login: tfkhdyt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Arne Keller <2012gdwu+github@posteo.de>
---
 pkgs/by-name/mi/minipom/package.nix | 96 +++++++++++++++++++++++++++++
 1 file changed, 96 insertions(+)
 create mode 100644 pkgs/by-name/mi/minipom/package.nix

diff --git a/pkgs/by-name/mi/minipom/package.nix b/pkgs/by-name/mi/minipom/package.nix
new file mode 100644
index 000000000000..80528cfafeb5
--- /dev/null
+++ b/pkgs/by-name/mi/minipom/package.nix
@@ -0,0 +1,96 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  cargo-tauri,
+  darwin,
+  glib-networking,
+  nodejs_22,
+  openssl,
+  pkg-config,
+  wrapGAppsHook3,
+  gobject-introspection,
+  at-spi2-atk,
+  atkmm,
+  cairo,
+  gdk-pixbuf,
+  glib,
+  gtk3,
+  harfbuzz,
+  librsvg,
+  libsoup_3,
+  pango,
+  webkitgtk_4_1,
+  alsa-lib,
+  zlib,
+  pnpm_9,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "minipom";
+  version = "0.9.4";
+
+  src = fetchFromGitHub {
+    owner = "tfkhdyt";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-/Xn0kndmxq2p+PgLDUMISemTwgEqQrqv7CiMErlBDng=";
+  };
+
+  cargoRoot = "src-tauri";
+  buildAndTestSubdir = cargoRoot;
+
+  sourceRoot = src.name;
+  cargoHash = "sha256-w2Rw3oakZ46NaYG/mkjpO1t6MqSeF1is24sB4RbDAOc=";
+
+  pnpmDeps = pnpm_9.fetchDeps {
+    inherit pname version src;
+    hash = "sha256-E1dfaEezU1EOGEqH+bURxgDx7mEUseKGQcVnhvoED7k=";
+  };
+
+  nativeBuildInputs =
+    [
+      cargo-tauri.hook
+
+      nodejs_22
+      pnpm_9.configHook
+
+      pkg-config
+      wrapGAppsHook3
+
+      gobject-introspection
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      rustPlatform.bindgenHook
+    ];
+
+  buildInputs =
+    [ openssl ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      glib-networking
+      at-spi2-atk
+      atkmm
+      cairo
+      gdk-pixbuf
+      glib
+      gtk3
+      harfbuzz
+      librsvg
+      libsoup_3
+      pango
+      webkitgtk_4_1
+      zlib
+      alsa-lib
+    ];
+
+  doCheck = false; # no tests
+
+  meta = {
+    homepage = "https://github.com/tfkhdyt/minipom";
+    description = "Minimalistic Pomodoro Timer GUI App";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ tfkhdyt ];
+    mainProgram = "minipom";
+  };
+}
