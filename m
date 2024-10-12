From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/58] nixos/tests/nixos-rebuild-target-host: fix test
Date: Sat, 12 Oct 2024 17:24:25 +0000
Message-ID: <348119.patch.0fb07c98f099@nixpkgs.nixlore.dev>
In-Reply-To: <348119@nixpkgs.nixlore.dev>
References: <348119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348119/commits/0fb07c98f0998d9bd450d51e99717d01ca73ce76
X-GitHub-Login: thtrf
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
