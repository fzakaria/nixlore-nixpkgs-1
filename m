From: "J.P. Graf" <42947828+caldetas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] strongswan disable EAP-PEAP
Date: Fri, 30 May 2025 13:26:05 +0000
Message-ID: <412345.patch.e2573b8534b3@nixpkgs.nixlore.dev>
In-Reply-To: <412345@nixpkgs.nixlore.dev>
References: <412345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412345/commits/e2573b8534b39b627d318e685268acf6b20ffce4
X-GitHub-Login: caldetas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/strongswan.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/strongswan.nix b/nixos/modules/services/networking/strongswan.nix
index dcf04d2a1917..eb54bdf9042c 100644
--- a/nixos/modules/services/networking/strongswan.nix
+++ b/nixos/modules/services/networking/strongswan.nix
@@ -42,7 +42,17 @@ let
         }
       }
     }
-
+    plugins {
+       eap-peap {
+         load = no
+       }
+       eap-md5 {
+         load = no
+       }
+       eap-gtc {
+         load = no
+       }
+      }
     starter {
       config_file = ${ipsecConf { inherit setup connections ca; }}
     }
