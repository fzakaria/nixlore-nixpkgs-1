From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/spamassassin: add reload triggers
Date: Wed, 02 Jul 2025 13:54:54 +0000
Message-ID: <421797.patch.edf1fd37ebbb@nixpkgs.nixlore.dev>
In-Reply-To: <421797@nixpkgs.nixlore.dev>
References: <421797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421797/commits/edf1fd37ebbb009004a6ceab6fab5b2c67e7eb88
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously, SpamAssassin did not pick up configuration changes
automatically.
---
 nixos/modules/services/mail/spamassassin.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/modules/services/mail/spamassassin.nix b/nixos/modules/services/mail/spamassassin.nix
index f34fad9b1606..522788325b40 100644
--- a/nixos/modules/services/mail/spamassassin.nix
+++ b/nixos/modules/services/mail/spamassassin.nix
@@ -183,6 +183,11 @@ in
         "sa-update.service"
       ];
 
+      reloadTriggers = [
+        config.environment.etc."mail/spamassassin/init.pre".source
+        config.environment.etc."mail/spamassassin/local.cf".source
+      ];
+
       serviceConfig = {
         User = "spamd";
         Group = "spamd";
