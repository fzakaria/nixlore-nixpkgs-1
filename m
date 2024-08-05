From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] sbctl: don't generate completions when cross compiling
Date: Mon, 05 Aug 2024 20:36:51 +0000
Message-ID: <332560.patch.9cc2c5f0fd02@nixpkgs.nixlore.dev>
In-Reply-To: <332560@nixpkgs.nixlore.dev>
References: <332560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332560/commits/9cc2c5f0fd022739a76f2bca0fb1156811bbc792
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/by-name/sb/sbctl/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sb/sbctl/package.nix b/pkgs/by-name/sb/sbctl/package.nix
index 6fecd4b14631..70f461686772 100644
--- a/pkgs/by-name/sb/sbctl/package.nix
+++ b/pkgs/by-name/sb/sbctl/package.nix
@@ -1,5 +1,6 @@
 { lib
 , buildGoModule
+, stdenv
 , fetchFromGitHub
 , installShellFiles
 , asciidoc
@@ -35,11 +36,11 @@ buildGoModule rec {
 
   postInstall = ''
     installManPage docs/sbctl.conf.5 docs/sbctl.8
-
+  '' + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd sbctl \
-    --bash <($out/bin/sbctl completion bash) \
-    --fish <($out/bin/sbctl completion fish) \
-    --zsh <($out/bin/sbctl completion zsh)
+      --bash <($out/bin/sbctl completion bash) \
+      --fish <($out/bin/sbctl completion fish) \
+      --zsh <($out/bin/sbctl completion zsh)
   '';
 
   passthru.updateScript = nix-update-script { };
