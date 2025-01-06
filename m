From: "rewine" <luhongxu@deepin.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neocmakelsp: 0.8.13 -> 0.8.15
Date: Mon, 06 Jan 2025 10:07:32 +0000
Message-ID: <371383.patch.656ed28e8d38@nixpkgs.nixlore.dev>
In-Reply-To: <371383@nixpkgs.nixlore.dev>
References: <371383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371383/commits/656ed28e8d388d46475af422fd0d2985a14e0805
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/neocmakelsp/package.nix | 33 ++++++++++---------------
 1 file changed, 13 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/ne/neocmakelsp/package.nix b/pkgs/by-name/ne/neocmakelsp/package.nix
index 01a36d4b2f67..ec13603654f6 100644
--- a/pkgs/by-name/ne/neocmakelsp/package.nix
+++ b/pkgs/by-name/ne/neocmakelsp/package.nix
@@ -1,40 +1,33 @@
 {
   lib,
-  stdenv,
-  fetchFromGitHub,
-  meson,
-  ninja,
-  python3,
   rustPlatform,
-  rustc,
-  cargo,
+  fetchFromGitHub,
+  installShellFiles,
 }:
 
-stdenv.mkDerivation rec {
+rustPlatform.buildRustPackage rec {
   pname = "neocmakelsp";
-  version = "0.8.13";
+  version = "0.8.15";
 
   src = fetchFromGitHub {
     owner = "Decodetalkers";
     repo = "neocmakelsp";
     rev = "v${version}";
-    hash = "sha256-MRno86pi389p2lBTu86LCPx5yFN76CbM5AXAs4bsl7c=";
+    hash = "sha256-TCzW8QPSCGufLQanwcvgA5YsTV/QqDs7NKgOMPOgGho=";
   };
 
-  cargoDeps = rustPlatform.fetchCargoTarball {
-    inherit pname version src;
-    hash = "sha256-UVXJF8jvZUcEWbsL+UmrO2VSlvowkXNGRbxCEmB89OU=";
-  };
+  cargoHash = "sha256-oRt4af7KqPIckzZ8FhCNjkVC/j2PdprFL91K/qUWV3g=";
 
   nativeBuildInputs = [
-    meson
-    ninja
-    python3
-    rustPlatform.cargoSetupHook
-    rustc
-    cargo
+    installShellFiles
   ];
 
+  postInstall = ''
+    installShellCompletion --bash completions/bash/neocmakelsp
+    installShellCompletion --fish completions/fish/neocmakelsp.fish
+    installShellCompletion --zsh completions/zsh/_neocmakelsp
+  '';
+
   meta = {
     description = "CMake lsp based on tower-lsp and treesitter";
     homepage = "https://github.com/Decodetalkers/neocmakelsp";
