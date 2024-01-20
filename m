From: "Gabriella Gonzalez" <Gabriel439@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/21] Remove unused `pkgs` parameter
Date: Sat, 20 Jan 2024 19:31:12 +0000
Message-ID: <282401.patch.9aa89945e1c5@nixpkgs.nixlore.dev>
In-Reply-To: <282401@nixpkgs.nixlore.dev>
References: <282401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282401/commits/9aa89945e1c5e58859e3b0aa8f987ae8c025316e
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

… as suggested by @roberth

Co-authored-by: Robert Hensing <roberth@users.noreply.github.com>
---
 nixos/lib/testing/nodes.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/lib/testing/nodes.nix b/nixos/lib/testing/nodes.nix
index aaf996c325d5..2a3f77bb5e0b 100644
--- a/nixos/lib/testing/nodes.nix
+++ b/nixos/lib/testing/nodes.nix
@@ -43,7 +43,7 @@ let
         [
           ./nixos-test-base.nix
           { key = "nodes"; _module.args.nodes = config.nodesCompat; }
-          ({ config, pkgs, ... }:
+          ({ config, ... }:
             {
               virtualisation.qemu.package = testModuleArgs.config.qemu.package;
               virtualisation.host.pkgs = hostPkgs;
