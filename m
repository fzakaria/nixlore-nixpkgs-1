From: "Spy" <spy@cosmics.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/14] choreo: init at 2025.0.2
Date: Tue, 04 Feb 2025 03:27:22 +0000
Message-ID: <379249.patch.30ca407e8d7e@nixpkgs.nixlore.dev>
In-Reply-To: <379249@nixpkgs.nixlore.dev>
References: <379249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379249/commits/30ca407e8d7e713cc9f6cdb8483199c0a1f3bce8
X-GitHub-Login: supercoolspy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/choreo/package.nix | 94 ++++++++++++++++++++++++++++++
 1 file changed, 94 insertions(+)
 create mode 100644 pkgs/by-name/ch/choreo/package.nix

diff --git a/pkgs/by-name/ch/choreo/package.nix b/pkgs/by-name/ch/choreo/package.nix
new file mode 100644
index 000000000000..9a55974e41ea
--- /dev/null
+++ b/pkgs/by-name/ch/choreo/package.nix
@@ -0,0 +1,94 @@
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
+  pname = "Choreo";
+  version = "2025.0.2";
+
+  src = fetchFromGitHub {
+    owner = "SleipnirGroup";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-0000000000000000000000000000000000000000000000000000";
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
+  meta = {
+    homepage = "https://choreo.autos/";
+    description = "A graphical tool for planning time-optimized trajectories for autonomous mobile robots in the FIRST Robotics Competition.";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ supercoolspy ];
+    mainProgram = "choreo";
+  };
+}
