From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pinact: add shell completions
Date: Tue, 20 May 2025 05:42:22 +0000
Message-ID: <408948.patch.7dec5f132bc1@nixpkgs.nixlore.dev>
In-Reply-To: <408948@nixpkgs.nixlore.dev>
References: <408948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408948/commits/7dec5f132bc146c508c2fe13081f4b02bd614668
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pinact/package.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/by-name/pi/pinact/package.nix b/pkgs/by-name/pi/pinact/package.nix
index 0056403c7af7..81849bb79419 100644
--- a/pkgs/by-name/pi/pinact/package.nix
+++ b/pkgs/by-name/pi/pinact/package.nix
@@ -1,7 +1,9 @@
 {
   lib,
+  stdenv,
   fetchFromGitHub,
   buildGoModule,
+  installShellFiles,
   versionCheckHook,
   nix-update-script,
 }:
@@ -26,6 +28,17 @@ buildGoModule (finalAttrs: {
 
   doCheck = true;
 
+  nativeBuildInputs = [
+    installShellFiles
+  ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd '${mainProgram}' \
+      --bash <("$out/bin/${mainProgram}" completion bash) \
+      --zsh <("$out/bin/${mainProgram}" completion zsh) \
+      --fish <("$out/bin/${mainProgram}" completion fish)
+  '';
+
   nativeInstallCheckInputs = [
     versionCheckHook
   ];
