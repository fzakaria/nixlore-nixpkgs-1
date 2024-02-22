From: "Jezen Thomas" <jezen@jezenthomas.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add missing config keys
Date: Thu, 22 Feb 2024 10:15:06 +0000
Message-ID: <290615.patch.ba36104947f2@nixpkgs.nixlore.dev>
In-Reply-To: <290615@nixpkgs.nixlore.dev>
References: <290615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290615/commits/ba36104947f26ef021d9ed5de78cb7b604c1ee52
X-GitHub-Login: jezen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-servers/keter/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/nixos/modules/services/web-servers/keter/default.nix b/nixos/modules/services/web-servers/keter/default.nix
index 0cd9c30cea14..3985d84e2ab4 100644
--- a/nixos/modules/services/web-servers/keter/default.nix
+++ b/nixos/modules/services/web-servers/keter/default.nix
@@ -54,6 +54,14 @@ Keep an old app running and swap the ports when the new one is booted
                   type = lib.types.port;
                   description = lib.mdDoc "port";
                 };
+                key = lib.mkOption {
+                  type = lib.types.str;
+                  description = lib.mdDoc "key";
+                };
+                certificate = lib.mkOption {
+                  type = lib.types.str;
+                  description = lib.mdDoc "certificate";
+                };
               };
             });
             description = lib.mdDoc ''
