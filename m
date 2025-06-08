From: "Louis Thevenet" <louis.tvnt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mcat-unwrapped: add shell completions
Date: Sun, 08 Jun 2025 13:43:52 +0000
Message-ID: <415029.patch.71f3ac41e777@nixpkgs.nixlore.dev>
In-Reply-To: <415029@nixpkgs.nixlore.dev>
References: <415029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415029/commits/71f3ac41e77759f402709a9e0e69bc9d58a36b7e
X-GitHub-Login: louis-thevenet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added shell completions installation
---
 pkgs/by-name/mc/mcat-unwrapped/package.nix | 22 ++++++++++++++++++++++
 pkgs/by-name/mc/mcat/package.nix           |  1 +
 2 files changed, 23 insertions(+)

diff --git a/pkgs/by-name/mc/mcat-unwrapped/package.nix b/pkgs/by-name/mc/mcat-unwrapped/package.nix
index c41828527550..207bb11e20cc 100644
--- a/pkgs/by-name/mc/mcat-unwrapped/package.nix
+++ b/pkgs/by-name/mc/mcat-unwrapped/package.nix
@@ -2,6 +2,9 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  installShellFiles,
+  stdenv,
+  buildPackages,
   nix-update-script,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -17,6 +20,25 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-c3OJURz6eObjIC6AHUP6l/a5zYFV0QZ3VIxShFCcm4U=";
 
+  nativeBuildInputs = [
+    installShellFiles
+  ];
+
+  postInstall =
+    let
+      mcat =
+        if stdenv.buildPlatform.canExecute stdenv.hostPlatform then
+          placeholder "out"
+        else
+          buildPackages.mcat-unwrapped;
+    in
+    ''
+      installShellCompletion --cmd mcat \
+        --bash <(${mcat}/bin/mcat --generate bash) \
+        --fish <(${mcat}/bin/mcat --generate fish) \
+        --zsh <(${mcat}/bin/mcat --generate zsh)
+    '';
+
   passthru = {
     updateScript = nix-update-script { };
   };
diff --git a/pkgs/by-name/mc/mcat/package.nix b/pkgs/by-name/mc/mcat/package.nix
index 9af71573fb08..c5953236638e 100644
--- a/pkgs/by-name/mc/mcat/package.nix
+++ b/pkgs/by-name/mc/mcat/package.nix
@@ -18,6 +18,7 @@ runCommand "mcat"
   }
   ''
     mkdir -p $out/bin
+    ln -s "${mcat-unwrapped}/share" "$out/share"
     makeWrapper ${lib.getExe mcat-unwrapped} $out/bin/mcat --prefix PATH : ${
       lib.makeBinPath ((lib.optional useChromium chromium) ++ (lib.optional useFfmpeg ffmpeg-headless))
     }
