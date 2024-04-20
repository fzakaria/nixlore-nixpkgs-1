From: "daru" <mica.tui@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] mixxc: use `buildFeatures`, enable all features by default
Date: Sat, 20 Apr 2024 09:03:44 +0000
Message-ID: <305497.patch.f45f66ac7ebe@nixpkgs.nixlore.dev>
In-Reply-To: <305497@nixpkgs.nixlore.dev>
References: <305497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305497/commits/f45f66ac7ebe001d31d62965ba34a854a48954d3
X-GitHub-Login: Daru-san
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mixxc/package.nix | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/mi/mixxc/package.nix b/pkgs/by-name/mi/mixxc/package.nix
index 96b15e687d42..32c8821dddbc 100644
--- a/pkgs/by-name/mi/mixxc/package.nix
+++ b/pkgs/by-name/mi/mixxc/package.nix
@@ -8,9 +8,9 @@
   gtk4,
   libxcb,
   installShellFiles,
-  enableWayland ? false,
-  enableSass ? false,
-  enableX11 ? false,
+  enableWayland ? true,
+  enableSass ? true,
+  enableX11 ? true,
 }:
 rustPlatform.buildRustPackage rec {
   pname = "mixxc";
@@ -23,15 +23,16 @@ rustPlatform.buildRustPackage rec {
   };
 
   cargoHash = "sha256-l9inqqUiLObrqd/8pNobwBbLaiPJD39YK/38CWfDh+Q=";
+
+  cargoBuildFlags = ["--locked"];
+  buildFeatures = with lib;
+    optionals enableWayland ["Wayland"]
+    ++ optionals enableX11 ["X11"]
+    ++ optionals enableSass ["Sass"];
+
   outputs = ["out" "man"];
-  cargoBuildFlags = with lib;
-    ["--locked"]
-    ++ optionals enableWayland ["--features Wayland"]
-    ++ optionals enableX11 ["--features X11"]
-    ++ optionals enableSass ["--features Sass"];
 
   nativeBuildInputs = [pkg-config installShellFiles];
-
   buildInputs = with lib;
     [libpulseaudio gtk4]
     ++ optionals enableWayland [gtk4-layer-shell]
