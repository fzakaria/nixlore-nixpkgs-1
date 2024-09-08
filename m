From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dasel: fix cross compilation
Date: Sun, 08 Sep 2024 12:38:21 +0000
Message-ID: <340507.patch.baeb94d9cf6d@nixpkgs.nixlore.dev>
In-Reply-To: <340507@nixpkgs.nixlore.dev>
References: <340507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340507/commits/baeb94d9cf6d570d7b729188a88a7406a9e63014
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/dasel/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/dasel/default.nix b/pkgs/applications/misc/dasel/default.nix
index 26ea5f2cad0b..f135a39a41e6 100644
--- a/pkgs/applications/misc/dasel/default.nix
+++ b/pkgs/applications/misc/dasel/default.nix
@@ -1,4 +1,5 @@
 { lib
+, stdenv
 , buildGoModule
 , fetchFromGitHub
 , installShellFiles
@@ -23,14 +24,14 @@ buildGoModule rec {
 
   nativeBuildInputs = [ installShellFiles ];
 
-  postInstall = ''
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd dasel \
       --bash <($out/bin/dasel completion bash) \
       --fish <($out/bin/dasel completion fish) \
       --zsh <($out/bin/dasel completion zsh)
   '';
 
-  doInstallCheck = true;
+  doInstallCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
   installCheckPhase = ''
     runHook preInstallCheck
     if [[ $($out/bin/dasel --version) == "dasel version ${version}" ]]; then
