From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/dovecot: do not run auth service under root
Date: Mon, 29 Jan 2024 18:42:54 +0000
Message-ID: <284816.patch.c03f2ccc701f@nixpkgs.nixlore.dev>
In-Reply-To: <284816@nixpkgs.nixlore.dev>
References: <284816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284816/commits/c03f2ccc701ffe10213e098cf5299e3f68e724cc
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to https://doc.dovecot.org/configuration_manual/service_configuration/#auth
PAM lookups are done by auth-workers, so the auth process typically doesn’t need permissions to do anything
---
 nixos/modules/services/mail/dovecot.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
index 8d298de6945b..b40798ed6d58 100644
--- a/nixos/modules/services/mail/dovecot.nix
+++ b/nixos/modules/services/mail/dovecot.nix
@@ -112,10 +112,6 @@ let
       pop3_uidl_format = %08Xv%08Xu
 
       auth_mechanisms = plain login
-
-      service auth {
-        user = root
-      }
     ''
 
     (
