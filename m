From: "Jon Hermansen" <jon@jh86.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos-install-tools: fix test for nixos-generate-config --flake
Date: Mon, 07 Jul 2025 00:07:38 +0000
Message-ID: <423058.patch.f32eccbb58ed@nixpkgs.nixlore.dev>
In-Reply-To: <423058@nixpkgs.nixlore.dev>
References: <423058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423058/commits/f32eccbb58ede5555796235ea0f86d2bd26ef827
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/nixos-generate-config.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/nixos-generate-config.nix b/nixos/tests/nixos-generate-config.nix
index 30d859e55140..a6ce77fcba89 100644
--- a/nixos/tests/nixos-generate-config.nix
+++ b/nixos/tests/nixos-generate-config.nix
@@ -8,6 +8,7 @@
       { config, pkgs, ... }: {
         imports = [ ./hardware-configuration.nix ];
       $bootLoaderConfig
+      $nixConfig
       $desktopConfiguration
       }
     '';
