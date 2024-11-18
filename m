From: "royce-c" <114127058+royce-c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/chrony: fix memory locking issue with graphene-hardened-light
Date: Mon, 18 Nov 2024 00:18:32 +0000
Message-ID: <356837.patch.9af100479c59@nixpkgs.nixlore.dev>
In-Reply-To: <356837@nixpkgs.nixlore.dev>
References: <356837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356837/commits/9af100479c5948d0dd833a745f45c5c1f2c27d7d
X-GitHub-Login: royce-c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The chronyd.service fails with 'graphene-hardened-light' unless enableMemoryLocking is set to false.
---
 nixos/modules/services/networking/ntp/chrony.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/ntp/chrony.nix b/nixos/modules/services/networking/ntp/chrony.nix
index 978b156414a7..7f187126cabd 100644
--- a/nixos/modules/services/networking/ntp/chrony.nix
+++ b/nixos/modules/services/networking/ntp/chrony.nix
@@ -74,8 +74,8 @@ in
 
       enableMemoryLocking = mkOption {
         type = types.bool;
-        default = config.environment.memoryAllocator.provider != "graphene-hardened";
-        defaultText = ''config.environment.memoryAllocator.provider != "graphene-hardened"'';
+        default = config.environment.memoryAllocator.provider != "graphene-hardened" && config.environment.memoryAllocator.provider != "graphene-hardened-light";
+        defaultText = ''config.environment.memoryAllocator.provider != "graphene-hardened" && config.environment.memoryAllocator.provider != "graphene-hardened-light"'';
         description = ''
           Whether to add the `-m` flag to lock memory.
         '';
