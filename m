From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/mosquitto: fix "listeners" option default
Date: Thu, 08 Aug 2024 22:00:19 +0000
Message-ID: <333317.patch.4265f4354cd5@nixpkgs.nixlore.dev>
In-Reply-To: <333317@nixpkgs.nixlore.dev>
References: <333317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333317/commits/4265f4354cd5325f08fc617697190a653307020e
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The option type is listOf, so the default should be an empty list, not
empty attrset.
---
 nixos/modules/services/networking/mosquitto.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/mosquitto.nix b/nixos/modules/services/networking/mosquitto.nix
index 1137c61df9a0..468f58b56bb1 100644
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
