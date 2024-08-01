From: "DCsunset" <DCsunset@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] step-cli: install shell completion
Date: Thu, 01 Aug 2024 22:56:15 +0000
Message-ID: <331629.patch.81343957e651@nixpkgs.nixlore.dev>
In-Reply-To: <331629@nixpkgs.nixlore.dev>
References: <331629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331629/commits/81343957e651c19f5199f3c032a4b67bee92e973
X-GitHub-Login: DCsunset
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/step-cli/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/st/step-cli/package.nix b/pkgs/by-name/st/step-cli/package.nix
index ce3793463590..e901cf614f09 100644
--- a/pkgs/by-name/st/step-cli/package.nix
+++ b/pkgs/by-name/st/step-cli/package.nix
@@ -1,7 +1,9 @@
 {
   lib,
+  stdenv,
   buildGoModule,
   fetchFromGitHub,
+  installShellFiles,
 }:
 let
   version = "0.27.2";
@@ -30,6 +32,15 @@ buildGoModule {
 
   vendorHash = "sha256-GD9TAvWqE3nvgVpoy/4CkkdVxliNMy+GNBXJtGSNVqo=";
 
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd step \
+      --bash <($out/bin/step completion bash) \
+      --zsh <($out/bin/step completion zsh) \
+      --fish <($out/bin/step completion fish)
+  '';
+
   meta = {
     description = "Zero trust swiss army knife for working with X509, OAuth, JWT, OATH OTP, etc";
     homepage = "https://smallstep.com/cli/";
