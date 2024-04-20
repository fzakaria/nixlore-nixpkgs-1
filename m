From: "daru" <mica.tui@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] mixxc: update build inputs
Date: Sat, 20 Apr 2024 09:03:43 +0000
Message-ID: <305497.patch.3ae491f737ad@nixpkgs.nixlore.dev>
In-Reply-To: <305497@nixpkgs.nixlore.dev>
References: <305497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305497/commits/3ae491f737adfb5155b7b01148b5b923081e5707
X-GitHub-Login: Daru-san
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed build inputs that were not used in the build process
Added build inputs for `wayland` and `X11` features
---
 pkgs/by-name/mi/mixxc/package.nix | 32 ++++++++++++++-----------------
 1 file changed, 14 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/mi/mixxc/package.nix b/pkgs/by-name/mi/mixxc/package.nix
index 8de30245e1f3..96b15e687d42 100644
--- a/pkgs/by-name/mi/mixxc/package.nix
+++ b/pkgs/by-name/mi/mixxc/package.nix
@@ -6,13 +6,12 @@
   libpulseaudio,
   gtk4-layer-shell,
   gtk4,
-  mold,
-  clang,
-  patchelf,
+  libxcb,
   installShellFiles,
-  features ? ["X11" "Wayland" "Sass"],
+  enableWayland ? false,
+  enableSass ? false,
+  enableX11 ? false,
 }:
-lib.checkListOfEnum "mixxc: features" ["X11" "Wayland" "Sass"] features
 rustPlatform.buildRustPackage rec {
   pname = "mixxc";
   version = "0.2.2";
@@ -25,22 +24,19 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-l9inqqUiLObrqd/8pNobwBbLaiPJD39YK/38CWfDh+Q=";
   outputs = ["out" "man"];
-  cargoBuildFlags = [
-    "--locked"
-    ("--features=" + builtins.concatStringsSep "," features)
-  ];
+  cargoBuildFlags = with lib;
+    ["--locked"]
+    ++ optionals enableWayland ["--features Wayland"]
+    ++ optionals enableX11 ["--features X11"]
+    ++ optionals enableSass ["--features Sass"];
 
   nativeBuildInputs = [pkg-config installShellFiles];
 
-  buildInputs = [
-    pkg-config
-    libpulseaudio.dev
-    gtk4-layer-shell.dev
-    gtk4.dev
-    mold
-    patchelf
-    clang
-  ];
+  buildInputs = with lib;
+    [libpulseaudio gtk4]
+    ++ optionals enableWayland [gtk4-layer-shell]
+    ++ optionals enableX11 [libxcb];
+
   postInstall = ''
     installManPage $src/doc/mixxc.1
   '';
