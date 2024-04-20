From: "daru" <mica.tui@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] mixxc: reformat using `nixfmt-rfc-style`
Date: Sat, 20 Apr 2024 09:03:46 +0000
Message-ID: <305497.patch.a935d6312a92@nixpkgs.nixlore.dev>
In-Reply-To: <305497@nixpkgs.nixlore.dev>
References: <305497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305497/commits/a935d6312a9292e2fa5499548bb5e49c9ff3352e
X-GitHub-Login: Daru-san
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mixxc/package.nix | 36 ++++++++++++++++++++-----------
 1 file changed, 23 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/mi/mixxc/package.nix b/pkgs/by-name/mi/mixxc/package.nix
index 2b2578c78e2a..5c0c280eafc5 100644
--- a/pkgs/by-name/mi/mixxc/package.nix
+++ b/pkgs/by-name/mi/mixxc/package.nix
@@ -25,19 +25,29 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-l9inqqUiLObrqd/8pNobwBbLaiPJD39YK/38CWfDh+Q=";
 
-  cargoBuildFlags = ["--locked"];
-  buildFeatures = with lib;
-    optionals enableWayland ["Wayland"]
-    ++ optionals enableX11 ["X11"]
-    ++ optionals enableSass ["Sass"];
+  cargoBuildFlags = [ "--locked" ];
+  buildFeatures = with lib; [
+    (optionals enableWayland "Wayland")
+    (optionals enableX11 "X11")
+    (optionals enableSass "Sass")
+  ];
 
-  outputs = ["out" "man"];
+  nativeBuildInputs = [
+    pkg-config
+    installShellFiles
+    wrapGAppsHook4
+  ];
+  buildInputs = with lib; [
+    libpulseaudio
+    gtk4
+    (optionals enableWayland gtk4-layer-shell)
+    (optionals enableX11 libxcb)
+  ];
 
-  nativeBuildInputs = [pkg-config installShellFiles wrapGAppsHook4];
-  buildInputs = with lib;
-    [libpulseaudio gtk4]
-    ++ optionals enableWayland [gtk4-layer-shell]
-    ++ optionals enableX11 [libxcb];
+  outputs = [
+    "out"
+    "man"
+  ];
 
   postInstall = ''
     installManPage $src/doc/mixxc.1
@@ -46,8 +56,8 @@ rustPlatform.buildRustPackage rec {
   meta = with lib; {
     description = "A minimalistic and customizable volume mixer";
     homepage = "https://github.com/Elvyria/mixxc";
-    license = with licenses; [mit];
-    maintainers = with maintainers; [daru-san];
+    license = with licenses; [ mit ];
+    maintainers = with maintainers; [ daru-san ];
     mainProgram = "mixxc";
     platforms = platforms.linux;
   };
