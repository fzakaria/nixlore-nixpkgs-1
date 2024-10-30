From: =?utf-8?b?6LCi6Ie06YKmIChYSUUgWmhpYmFuZyk=?= <Yeking@Red54.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ndppd: default rule method should be static
Date: Wed, 30 Oct 2024 02:36:31 +0000
Message-ID: <352258.patch.6b571301b63b@nixpkgs.nixlore.dev>
In-Reply-To: <352258@nixpkgs.nixlore.dev>
References: <352258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352258/commits/6b571301b63b5e71060ae6efaa1aca8df07291ce
X-GitHub-Login: Red54
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/DanielAdolfsson/ndppd/blob/eb81b8f/ndppd.conf.5#L107

Signed-off-by: 谢致邦 (XIE Zhibang) <Yeking@Red54.com>
---
 nixos/modules/services/networking/ndppd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/ndppd.nix b/nixos/modules/services/networking/ndppd.nix
index 102bf1160cd0..69cda2153642 100644
--- a/nixos/modules/services/networking/ndppd.nix
+++ b/nixos/modules/services/networking/ndppd.nix
@@ -91,7 +91,7 @@ let
           auto: Same as iface, but instead of manually specifying the outgoing
             interface, check for a matching route in /proc/net/ipv6_route.
         '';
-        default = "auto";
+        default = "static";
       };
       interface = mkOption {
         type = types.nullOr types.str;
