From: "Haseeb Majid" <hello@haseebmajid.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kaf: add shell completions
Date: Tue, 08 Jul 2025 18:33:15 +0000
Message-ID: <423556.patch.0dd1faf8e12a@nixpkgs.nixlore.dev>
In-Reply-To: <423556@nixpkgs.nixlore.dev>
References: <423556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423556/commits/0dd1faf8e12a7a89ea00d2414cb37ab1437e0ef8
X-GitHub-Login: hmajid2301
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kaf/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/ka/kaf/package.nix b/pkgs/by-name/ka/kaf/package.nix
index 34a542b8ac3a..65fec0f2e434 100644
--- a/pkgs/by-name/ka/kaf/package.nix
+++ b/pkgs/by-name/ka/kaf/package.nix
@@ -2,6 +2,8 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  installShellFiles,
+  stdenv,
 }:
 
 buildGoModule rec {
@@ -17,9 +19,18 @@ buildGoModule rec {
 
   vendorHash = "sha256-1QcQeeYQFsStK27NVdyCAb1Y40lyifBf0dlSgzocG3Y=";
 
+  nativeBuildInputs = [ installShellFiles ];
+
   # Many tests require a running Kafka instance
   doCheck = false;
 
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd kaf \
+      --bash <($out/bin/kaf completion bash) \
+      --zsh <($out/bin/kaf completion zsh) \
+      --fish <($out/bin/kaf completion fish)
+  '';
+
   meta = with lib; {
     description = "Modern CLI for Apache Kafka, written in Go";
     mainProgram = "kaf";
