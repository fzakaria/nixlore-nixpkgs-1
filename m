From: "Thomas BESSOU" <thomas.bessou@hotmail.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/avahi: Fix incorrect defaultText of services.avahi.ipv6
Date: Wed, 03 Jan 2024 15:12:38 +0000
Message-ID: <278500.patch.a85739af7e65@nixpkgs.nixlore.dev>
In-Reply-To: <278500@nixpkgs.nixlore.dev>
References: <278500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278500/commits/a85739af7e65554c487405bfaa842f2b145d0911
X-GitHub-Login: Ten0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to have been forgotten in bba808dbfa89c8d974b248f4bf3c7716312dc704, where we changed the default from `config.networking.enableIPv6` to `false`.
---
 nixos/modules/services/networking/avahi-daemon.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/networking/avahi-daemon.nix b/nixos/modules/services/networking/avahi-daemon.nix
index 89b30996e8fa..08fc092e230c 100644
--- a/nixos/modules/services/networking/avahi-daemon.nix
+++ b/nixos/modules/services/networking/avahi-daemon.nix
@@ -95,7 +95,6 @@ in
     ipv6 = mkOption {
       type = types.bool;
       default = false;
-      defaultText = literalExpression "config.networking.enableIPv6";
       description = lib.mdDoc "Whether to use IPv6.";
     };
 
