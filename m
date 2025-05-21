From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] authelia: fix cross build
Date: Wed, 21 May 2025 13:08:35 +0000
Message-ID: <409414.patch.645dcf4f864e@nixpkgs.nixlore.dev>
In-Reply-To: <409414@nixpkgs.nixlore.dev>
References: <409414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409414/commits/645dcf4f864e256d85868dc332b660653a95b619
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 490a00c7d98adc51c4c41dd5bbe5a3f4845ed6bc)
---
 pkgs/servers/authelia/default.nix | 21 ++++++++++++---------
 1 file changed, 12 insertions(+), 9 deletions(-)

diff --git a/pkgs/servers/authelia/default.nix b/pkgs/servers/authelia/default.nix
index beea275ace20..1d247e4899cb 100644
--- a/pkgs/servers/authelia/default.nix
+++ b/pkgs/servers/authelia/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   nodejs,
   pnpm,
   fetchFromGitHub,
@@ -59,15 +60,17 @@ buildGoModule rec {
   # several tests with networking and several that want chromium
   doCheck = false;
 
-  postInstall = ''
-    mkdir -p $out/etc/authelia
-    cp config.template.yml $out/etc/authelia
-
-    installShellCompletion --cmd authelia \
-      --bash <($out/bin/authelia completion bash) \
-      --fish <($out/bin/authelia completion fish) \
-      --zsh <($out/bin/authelia completion zsh)
-  '';
+  postInstall =
+    ''
+      mkdir -p $out/etc/authelia
+      cp config.template.yml $out/etc/authelia
+    ''
+    + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+      installShellCompletion --cmd authelia \
+        --bash <($out/bin/authelia completion bash) \
+        --fish <($out/bin/authelia completion fish) \
+        --zsh <($out/bin/authelia completion zsh)
+    '';
 
   doInstallCheck = true;
   installCheckPhase = ''
