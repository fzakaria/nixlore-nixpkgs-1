From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/nixos-rebuild-target-host: fix test
Date: Sat, 12 Oct 2024 07:33:25 +0000
Message-ID: <348044.patch.ca82458e7727@nixpkgs.nixlore.dev>
In-Reply-To: <348044@nixpkgs.nixlore.dev>
References: <348044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348044/commits/ca82458e77271dd01ed2f01c96fd5b2be0164457
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #348043
---
 nixos/tests/nixos-rebuild-target-host.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/tests/nixos-rebuild-target-host.nix b/nixos/tests/nixos-rebuild-target-host.nix
index bf80b2fa6606..4a210f94fd22 100644
--- a/nixos/tests/nixos-rebuild-target-host.nix
+++ b/nixos/tests/nixos-rebuild-target-host.nix
@@ -24,6 +24,8 @@ import ./make-test-python.nix ({ pkgs, ... }: {
 
       system.build.privateKey = snakeOilPrivateKey;
       system.build.publicKey = snakeOilPublicKey;
+      # needed to provide STC implementation for target
+      system.switch.enable = true;
     };
 
     target = { nodes, lib, ... }: let
