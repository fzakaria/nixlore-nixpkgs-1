From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] yazi-unwrapped: use finalAttrs
Date: Wed, 26 Feb 2025 23:01:08 +0000
Message-ID: <385409.patch.a77350764593@nixpkgs.nixlore.dev>
In-Reply-To: <385409@nixpkgs.nixlore.dev>
References: <385409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385409/commits/a77350764593cdf8cdfe8676de0761864928b204
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should be better for overriding sources
---
 pkgs/by-name/ya/yazi-unwrapped/package.nix | 50 ++++++++++------------
 1 file changed, 22 insertions(+), 28 deletions(-)

diff --git a/pkgs/by-name/ya/yazi-unwrapped/package.nix b/pkgs/by-name/ya/yazi-unwrapped/package.nix
index 14d97d43dc30..a9cc88e17e60 100644
--- a/pkgs/by-name/ya/yazi-unwrapped/package.nix
+++ b/pkgs/by-name/ya/yazi-unwrapped/package.nix
@@ -8,34 +8,13 @@
   Foundation,
   rust-jemalloc-sys,
 }:
-let
-  version = "25.2.26";
-
-  code_src = fetchFromGitHub {
-    owner = "sxyazi";
-    repo = "yazi";
-    tag = "v${version}";
-    hash = "sha256-DqhqpQRCSBTGonL9+bP7pA3mO2CemlbhwzShVdrL1/0=";
-  };
-
-  man_src = fetchFromGitHub {
-    name = "manpages"; # needed to ensure name is unique
-    owner = "yazi-rs";
-    repo = "manpages";
-    rev = "8950e968f4a1ad0b83d5836ec54a070855068dbf";
-    hash = "sha256-kEVXejDg4ChFoMNBvKlwdFEyUuTcY2VuK9j0PdafKus=";
-  };
-in
-rustPlatform.buildRustPackage {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "yazi";
-  inherit version;
+  version = "25.2.26";
 
-  srcs = [
-    code_src
-    man_src
-  ];
+  srcs = builtins.attrValues finalAttrs.passthru.srcs;
 
-  sourceRoot = code_src.name;
+  sourceRoot = finalAttrs.passthru.srcs.code_src.name;
 
   useFetchCargoVendor = true;
   cargoHash = "sha256-xg37aypFKY0ZG9GOkygTHlOAjqkTuhLNKo8Fz6MF2ZY=";
@@ -53,14 +32,29 @@ rustPlatform.buildRustPackage {
       --fish ./yazi-boot/completions/yazi.fish \
       --zsh  ./yazi-boot/completions/_yazi
 
-    installManPage ../${man_src.name}/yazi{.1,-config.5}
+    installManPage ../${finalAttrs.passthru.srcs.man_src.name}/yazi{.1,-config.5}
 
     install -Dm444 assets/yazi.desktop -t $out/share/applications
     install -Dm444 assets/logo.png $out/share/pixmaps/yazi.png
   '';
 
   passthru.updateScript.command = [ ./update.sh ];
-  passthru.srcs = { inherit code_src man_src; }; # for updating sources
+  passthru.srcs = {
+    code_src = fetchFromGitHub {
+      owner = "sxyazi";
+      repo = "yazi";
+      tag = "v${finalAttrs.version}";
+      hash = "sha256-DqhqpQRCSBTGonL9+bP7pA3mO2CemlbhwzShVdrL1/0=";
+    };
+
+    man_src = fetchFromGitHub {
+      name = "manpages"; # needed to ensure name is unique
+      owner = "yazi-rs";
+      repo = "manpages";
+      rev = "8950e968f4a1ad0b83d5836ec54a070855068dbf";
+      hash = "sha256-kEVXejDg4ChFoMNBvKlwdFEyUuTcY2VuK9j0PdafKus=";
+    };
+  };
 
   meta = {
     description = "Blazing fast terminal file manager written in Rust, based on async I/O";
@@ -76,4 +70,4 @@ rustPlatform.buildRustPackage {
     ];
     mainProgram = "yazi";
   };
-}
+})
