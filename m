From: =?utf-8?q?Christina_S=C3=B8rensen?= <ces@fem.gg>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] morph: install shell completions
Date: Wed, 15 Jan 2025 12:12:49 +0000
Message-ID: <374034.patch.59a03e19445c@nixpkgs.nixlore.dev>
In-Reply-To: <374034@nixpkgs.nixlore.dev>
References: <374034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374034/commits/59a03e19445c04a998985310b67a35934a1796cf
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Christina Sørensen <ces@fem.gg>
---
 pkgs/by-name/mo/morph/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mo/morph/package.nix b/pkgs/by-name/mo/morph/package.nix
index 4e3d9b410c73..d1df1b6a0a5f 100644
--- a/pkgs/by-name/mo/morph/package.nix
+++ b/pkgs/by-name/mo/morph/package.nix
@@ -3,6 +3,7 @@
   fetchFromGitHub,
   lib,
   makeWrapper,
+  installShellFiles,
   openssh,
 }:
 
@@ -19,7 +20,7 @@ buildGoModule rec {
 
   vendorHash = "sha256-zQlMtbXgrH83zrcIoOuFhb2tYCeQ1pz4UQUvRIsLMCE=";
 
-  nativeBuildInputs = [ makeWrapper ];
+  nativeBuildInputs = [ makeWrapper installShellFiles ];
 
   ldflags = [
     "-X main.version=${version}"
@@ -30,6 +31,9 @@ buildGoModule rec {
     mkdir -p $lib
     cp -v ./data/*.nix $lib
     wrapProgram $out/bin/morph --prefix PATH : ${lib.makeBinPath [ openssh ]};
+    installShellCompletion --cmd morph \
+      --bash <($out/bin/morph --completion-script-bash) \
+      --zsh <($out/bin/morph --completion-script-zsh)
   '';
 
   outputs = [
