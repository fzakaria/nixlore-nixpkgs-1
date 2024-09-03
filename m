From: "Nikita Pedorich" <pedorich.n@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] saml2aws: format with nixfmt-rfc-style
Date: Tue, 03 Sep 2024 09:43:54 +0000
Message-ID: <339219.patch.b2654f9d8ee9@nixpkgs.nixlore.dev>
In-Reply-To: <339219@nixpkgs.nixlore.dev>
References: <339219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339219/commits/b2654f9d8ee9cdd2606ae264d2a135568cd723a0
X-GitHub-Login: pedorich-n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/saml2aws/default.nix | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/security/saml2aws/default.nix b/pkgs/tools/security/saml2aws/default.nix
index aedbc5f794fd..14e408275e34 100644
--- a/pkgs/tools/security/saml2aws/default.nix
+++ b/pkgs/tools/security/saml2aws/default.nix
@@ -1,4 +1,11 @@
-{ lib, stdenv, buildGoModule, fetchFromGitHub, installShellFiles, AppKit }:
+{
+  lib,
+  stdenv,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+  AppKit,
+}:
 
 buildGoModule rec {
   pname = "saml2aws";
@@ -16,7 +23,10 @@ buildGoModule rec {
   nativeBuildInputs = [ installShellFiles ];
   buildInputs = lib.optionals stdenv.isDarwin [ AppKit ];
 
-  subPackages = [ "." "cmd/saml2aws" ];
+  subPackages = [
+    "."
+    "cmd/saml2aws"
+  ];
 
   ldflags = [
     "-X main.Version=${version}"
@@ -31,8 +41,8 @@ buildGoModule rec {
   meta = with lib; {
     description = "CLI tool which enables you to login and retrieve AWS temporary credentials using a SAML IDP";
     mainProgram = "saml2aws";
-    homepage    = "https://github.com/Versent/saml2aws";
-    license     = licenses.mit;
+    homepage = "https://github.com/Versent/saml2aws";
+    license = licenses.mit;
     maintainers = [ lib.maintainers.pmyjavec ];
   };
 }
