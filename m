From: "Zane Dufour" <zane@znd4.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spacectl: add shell completions
Date: Tue, 19 Nov 2024 15:10:33 +0000
Message-ID: <357298.patch.7a1656b23006@nixpkgs.nixlore.dev>
In-Reply-To: <357298@nixpkgs.nixlore.dev>
References: <357298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357298/commits/7a1656b23006f6573b0ff29f8890a5d55295216e
X-GitHub-Login: znd4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

recommendations

Co-authored-by: seth <getchoo@tuta.io>

Update pkgs/by-name/sp/spacectl/package.nix

Co-authored-by: seth <getchoo@tuta.io>

Update pkgs/by-name/sp/spacectl/package.nix

Co-authored-by: Bruno BELANYI <bruno@belanyi.fr>

nixfmt
---
 pkgs/by-name/sp/spacectl/package.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/by-name/sp/spacectl/package.nix b/pkgs/by-name/sp/spacectl/package.nix
index 2684a7708f15..59d40610178f 100644
--- a/pkgs/by-name/sp/spacectl/package.nix
+++ b/pkgs/by-name/sp/spacectl/package.nix
@@ -1,7 +1,10 @@
 {
   lib,
+  stdenv,
   buildGoModule,
   fetchFromGitHub,
+  installShellFiles,
+  buildPackages,
 }:
 
 buildGoModule rec {
@@ -17,6 +20,19 @@ buildGoModule rec {
 
   vendorHash = "sha256-SYfXG6YM0Q2rCnoTM2tYvE17uBCD8yQiW/5DTCxMPWo=";
 
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall =
+    let
+      emulator = stdenv.hostPlatform.emulator buildPackages;
+    in
+    ''
+      installShellCompletion --cmd spacectl \
+        --bash <(${emulator} $out/bin/spacectl completion bash) \
+        --fish <(${emulator} $out/bin/spacectl completion fish) \
+        --zsh <(${emulator} $out/bin/spacectl completion zsh) \
+    '';
+
   meta = {
     homepage = "https://github.com/spacelift-io/spacectl";
     description = "Spacelift client and CLI";
