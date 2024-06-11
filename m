From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/portunus: fix dex returning no groups
Date: Tue, 11 Jun 2024 20:40:26 +0000
Message-ID: <319130.patch.de7d257e3ac9@nixpkgs.nixlore.dev>
In-Reply-To: <319130@nixpkgs.nixlore.dev>
References: <319130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319130/commits/de7d257e3ac964f19c03d5a04540e055053d11b0
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream config hints at using a capitalized DN which is wrong.
See https://dexidp.io/docs/connectors/ldap/ , especially near: Use "DN" here not "uid"
---
 nixos/modules/services/misc/portunus.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/portunus.nix b/nixos/modules/services/misc/portunus.nix
index c7abb2cfa2a3..ce9024fad2ba 100644
--- a/nixos/modules/services/misc/portunus.nix
+++ b/nixos/modules/services/misc/portunus.nix
@@ -214,7 +214,7 @@ in
                 baseDN = "ou=groups,${cfg.ldap.suffix}";
                 filter = "(objectclass=groupOfNames)";
                 nameAttr = "cn";
-                userMatchers = [{ userAttr = "DN"; groupAttr = "member"; }];
+                userMatchers = [{ userAttr = "dn"; groupAttr = "member"; }];
               };
             };
           }];
