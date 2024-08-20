From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 051/100] nixos/mosquitto: fix "listeners" option default
Date: Tue, 20 Aug 2024 03:58:33 +0000
Message-ID: <335981.patch.c8ab0eb08bc0@nixpkgs.nixlore.dev>
In-Reply-To: <335981@nixpkgs.nixlore.dev>
References: <335981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335981/commits/c8ab0eb08bc01a31b621ceb2b381ab4bbb0d1566
X-GitHub-Login: master-hax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The option type is listOf, so the default should be an empty list, not
empty attrset.

(cherry picked from commit 4265f4354cd5325f08fc617697190a653307020e)
---
 nixos/modules/services/networking/mosquitto.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/mosquitto.nix b/nixos/modules/services/networking/mosquitto.nix
index 9825af47777e..1f5e3620ebf8 100644
--- a/nixos/modules/services/networking/mosquitto.nix
+++ b/nixos/modules/services/networking/mosquitto.nix
@@ -483,7 +483,7 @@ let
 
     listeners = mkOption {
       type = listOf listenerOptions;
-      default = {};
+      default = [];
       description = ''
         Listeners to configure on this broker.
       '';
