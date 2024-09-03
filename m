From: "Nikita Pedorich" <pedorich.n@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] saml2aws: install shell completion
Date: Tue, 03 Sep 2024 09:43:53 +0000
Message-ID: <339219.patch.1f0c6450b3c3@nixpkgs.nixlore.dev>
In-Reply-To: <339219@nixpkgs.nixlore.dev>
References: <339219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339219/commits/1f0c6450b3c33e627a5b93953e7c2d029dca5862
X-GitHub-Login: pedorich-n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/saml2aws/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/security/saml2aws/default.nix b/pkgs/tools/security/saml2aws/default.nix
index 72d1580134b4..aedbc5f794fd 100644
--- a/pkgs/tools/security/saml2aws/default.nix
+++ b/pkgs/tools/security/saml2aws/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, buildGoModule, fetchFromGitHub, AppKit }:
+{ lib, stdenv, buildGoModule, fetchFromGitHub, installShellFiles, AppKit }:
 
 buildGoModule rec {
   pname = "saml2aws";
@@ -13,6 +13,7 @@ buildGoModule rec {
 
   vendorHash = "sha256-gtl8T8wXnpLgDZc6qSgFKpA+XbcLNHf20ieBkyNdE+s=";
 
+  nativeBuildInputs = [ installShellFiles ];
   buildInputs = lib.optionals stdenv.isDarwin [ AppKit ];
 
   subPackages = [ "." "cmd/saml2aws" ];
@@ -21,6 +22,12 @@ buildGoModule rec {
     "-X main.Version=${version}"
   ];
 
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd saml2aws \
+      --bash <($out/bin/saml2aws --completion-script-bash) \
+      --zsh <($out/bin/saml2aws --completion-script-zsh)
+  '';
+
   meta = with lib; {
     description = "CLI tool which enables you to login and retrieve AWS temporary credentials using a SAML IDP";
     mainProgram = "saml2aws";
