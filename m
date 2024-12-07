From: "Alex James" <git@alextjam.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wormhole-william: install shell completions
Date: Sat, 07 Dec 2024 02:11:52 +0000
Message-ID: <362652.patch.4d5a42681aac@nixpkgs.nixlore.dev>
In-Reply-To: <362652@nixpkgs.nixlore.dev>
References: <362652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362652/commits/4d5a42681aacd9d62b64dd977ab951947f58790c
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wo/wormhole-william/package.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/wo/wormhole-william/package.nix b/pkgs/by-name/wo/wormhole-william/package.nix
index aeecc73e64d9..eaf637ea3843 100644
--- a/pkgs/by-name/wo/wormhole-william/package.nix
+++ b/pkgs/by-name/wo/wormhole-william/package.nix
@@ -1,4 +1,4 @@
-{ lib, buildGoModule, fetchFromGitHub }:
+{ lib, stdenv, buildGoModule, fetchFromGitHub, installShellFiles }:
 
 buildGoModule rec {
   pname = "wormhole-william";
@@ -22,6 +22,15 @@ buildGoModule rec {
                 "SkipWormholeDirectoryTransportSendRecvDirect"
   '';
 
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd wormhole-william \
+      --bash <($out/bin/wormhole-william shell-completion bash) \
+      --fish <($out/bin/wormhole-william shell-completion fish) \
+      --zsh <($out/bin/wormhole-william shell-completion zsh)
+  '';
+
   meta = with lib; {
     homepage = "https://github.com/psanford/wormhole-william";
     description = "End-to-end encrypted file transfers";
