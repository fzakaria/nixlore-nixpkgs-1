From: "Robin Krahl" <robin.krahl@ireas.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/hardware.nitrokey: replace libnitrokey with nitrokey-udev-rules
Date: Wed, 30 Oct 2024 22:50:25 +0000
Message-ID: <352481.patch.38ec993a582f@nixpkgs.nixlore.dev>
In-Reply-To: <352481@nixpkgs.nixlore.dev>
References: <352481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352481/commits/38ec993a582f85ed1a792d31dd162f24c21b5311
X-GitHub-Login: robinkrahl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As libnitrokey is no longer developed, the udev rules have been moved to
a separate repository, nitrokey-udev-rules, that is now also available
as a package in nixpkgs.

See also: https://github.com/NixOS/nixpkgs/issues/351921
---
 nixos/modules/hardware/nitrokey.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/hardware/nitrokey.nix b/nixos/modules/hardware/nitrokey.nix
index 08d6b16790f7..517be7c897bc 100644
--- a/nixos/modules/hardware/nitrokey.nix
+++ b/nixos/modules/hardware/nitrokey.nix
@@ -19,6 +19,6 @@ in
   };
 
   config = lib.mkIf cfg.enable {
-    services.udev.packages = [ pkgs.libnitrokey ];
+    services.udev.packages = [ pkgs.nitrokey-udev-rules ];
   };
 }
