From: =?utf-8?b?6LCi6Ie06YKmIChYSUUgWmhpYmFuZyk=?= <Yeking@Red54.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] ndppd: add autowire proxy option
Date: Wed, 13 Nov 2024 07:18:12 +0000
Message-ID: <355605.patch.fa6b546013cc@nixpkgs.nixlore.dev>
In-Reply-To: <355605@nixpkgs.nixlore.dev>
References: <355605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355605/commits/fa6b546013ccc8f70906cc7b85866b2c7cd25b96
X-GitHub-Login: Red54
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: 谢致邦 (XIE Zhibang) <Yeking@Red54.com>
---
 nixos/modules/services/networking/ndppd.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/nixos/modules/services/networking/ndppd.nix b/nixos/modules/services/networking/ndppd.nix
index 69cda2153642..0b1827a2d0b8 100644
--- a/nixos/modules/services/networking/ndppd.nix
+++ b/nixos/modules/services/networking/ndppd.nix
@@ -12,6 +12,7 @@ let
     route-ttl ${toString cfg.routeTTL}
     ${render cfg.proxies (proxyInterfaceName: proxy: ''
     proxy ${prefer proxy.interface proxyInterfaceName} {
+      autowire ${boolToString proxy.autowire}
       router ${boolToString proxy.router}
       timeout ${toString proxy.timeout}
       ttl ${toString proxy.ttl}
@@ -33,6 +34,14 @@ let
         '';
         default = null;
       };
+      autowire = mkOption {
+        type = types.bool;
+        description = ''
+          Controls whether ndppd will automatically create host entries in the routing
+          tables when ndppd receives Neighbor Advertisements on a listening interface.
+        '';
+        default = false;
+      };
       router = mkOption {
         type = types.bool;
         description = ''
