From: "Matthieu C." <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] novops: add autocompletion
Date: Tue, 27 Aug 2024 23:13:19 +0000
Message-ID: <337813.patch.2b0500e5ee6d@nixpkgs.nixlore.dev>
In-Reply-To: <337813@nixpkgs.nixlore.dev>
References: <337813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337813/commits/2b0500e5ee6d76f96dadf37e0121462f58689029
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/novops/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/no/novops/package.nix b/pkgs/by-name/no/novops/package.nix
index 02f11dc208dd..5d9d07379565 100644
--- a/pkgs/by-name/no/novops/package.nix
+++ b/pkgs/by-name/no/novops/package.nix
@@ -4,6 +4,7 @@
 , pkg-config
 , openssl
 , stdenv
+, installShellFiles
 , libiconv
 , darwin
 }:
@@ -29,6 +30,7 @@ rustPlatform.buildRustPackage rec {
   ];
 
   nativeBuildInputs = [
+    installShellFiles
     pkg-config # required for openssl-sys
   ];
 
@@ -38,6 +40,13 @@ rustPlatform.buildRustPackage rec {
       "--lib"
   ];
 
+  postInstall = ''
+    installShellCompletion --cmd novops \
+      --bash <($out/bin/novops completion bash) \
+      --fish <($out/bin/novops completion fish) \
+      --zsh <($out/bin/novops completion zsh)
+  '';
+
   meta = with lib; {
     description = "Cross-platform secret & config manager for development and CI environments";
     homepage = "https://github.com/PierreBeucher/novops";
