From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/hydra: replace nettools with hostname-debian
Date: Fri, 04 Jul 2025 10:03:29 +0000
Message-ID: <422364.patch.c265181102cf@nixpkgs.nixlore.dev>
In-Reply-To: <422364@nixpkgs.nixlore.dev>
References: <422364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422364/commits/c265181102cf03ef52b875483fd89d4d9c5a7d33
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Motivated by https://github.com/NixOS/hydra/pull/1493
---
 .../services/continuous-integration/hydra/default.nix     | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/continuous-integration/hydra/default.nix b/nixos/modules/services/continuous-integration/hydra/default.nix
index 817adfb2112e..8195d940f2fe 100644
--- a/nixos/modules/services/continuous-integration/hydra/default.nix
+++ b/nixos/modules/services/continuous-integration/hydra/default.nix
@@ -423,11 +423,11 @@ in
         "network.target"
       ];
       path = [
+        config.nix.package
         hydra-package
-        pkgs.net-tools
-        pkgs.openssh
         pkgs.bzip2
-        config.nix.package
+        pkgs.hostname-debian
+        pkgs.openssh
       ];
       restartTriggers = [ hydraConf ];
       environment = env // {
@@ -458,8 +458,8 @@ in
         "network-online.target"
       ];
       path = with pkgs; [
+        hostname-debian
         hydra-package
-        net-tools
         jq
       ];
       restartTriggers = [ hydraConf ];
