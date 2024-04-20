From: "daru" <mica.tui@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] mixxc: init at 0.2.2
Date: Sat, 20 Apr 2024 09:03:42 +0000
Message-ID: <305497.patch.5d950ae28e63@nixpkgs.nixlore.dev>
In-Reply-To: <305497@nixpkgs.nixlore.dev>
References: <305497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305497/commits/5d950ae28e632bf387d47874d27f0941e37caa9f
X-GitHub-Login: Daru-san
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mixxc/package.nix | 56 +++++++++++++++++++++++++++++++
 1 file changed, 56 insertions(+)
 create mode 100644 pkgs/by-name/mi/mixxc/package.nix

diff --git a/pkgs/by-name/mi/mixxc/package.nix b/pkgs/by-name/mi/mixxc/package.nix
new file mode 100644
index 000000000000..8de30245e1f3
--- /dev/null
+++ b/pkgs/by-name/mi/mixxc/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  rustPlatform,
+  fetchCrate,
+  pkg-config,
+  libpulseaudio,
+  gtk4-layer-shell,
+  gtk4,
+  mold,
+  clang,
+  patchelf,
+  installShellFiles,
+  features ? ["X11" "Wayland" "Sass"],
+}:
+lib.checkListOfEnum "mixxc: features" ["X11" "Wayland" "Sass"] features
+rustPlatform.buildRustPackage rec {
+  pname = "mixxc";
+  version = "0.2.2";
+
+  src = fetchCrate {
+    pname = "mixxc";
+    inherit version;
+    hash = "sha256-Y/9l8t6Vz7yq9T1AyoHnWmIcju1rfcV0S74hiK1fEjo=";
+  };
+
+  cargoHash = "sha256-l9inqqUiLObrqd/8pNobwBbLaiPJD39YK/38CWfDh+Q=";
+  outputs = ["out" "man"];
+  cargoBuildFlags = [
+    "--locked"
+    ("--features=" + builtins.concatStringsSep "," features)
+  ];
+
+  nativeBuildInputs = [pkg-config installShellFiles];
+
+  buildInputs = [
+    pkg-config
+    libpulseaudio.dev
+    gtk4-layer-shell.dev
+    gtk4.dev
+    mold
+    patchelf
+    clang
+  ];
+  postInstall = ''
+    installManPage $src/doc/mixxc.1
+  '';
+
+  meta = with lib; {
+    description = "A minimalistic and customizable volume mixer";
+    homepage = "https://github.com/Elvyria/mixxc";
+    license = with licenses; [mit];
+    maintainers = with maintainers; [daru-san];
+    mainProgram = "mixxc";
+    platforms = platforms.linux;
+  };
+}
