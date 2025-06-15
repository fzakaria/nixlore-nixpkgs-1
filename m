From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] treewide: migrate postfix configurations to service.postfix.config
Date: Sun, 15 Jun 2025 01:08:30 +0000
Message-ID: <416840.patch.029f408b94cc@nixpkgs.nixlore.dev>
In-Reply-To: <416840@nixpkgs.nixlore.dev>
References: <416840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416840/commits/029f408b94ccd9d28ae4d235d5646a053b905368
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `services.postfix.config` option is a freeform type that represents
settings in `main.cf`. The top-level options on the postfix module were
replaced by these and that is the reason behind this migration.
---
 nixos/modules/services/mail/mailman.md           |  8 +++++---
 nixos/modules/services/mail/mailman.nix          |  2 +-
 nixos/modules/services/mail/mlmmj.nix            |  7 ++++---
 nixos/modules/services/mail/schleuder.nix        |  4 +---
 nixos/modules/services/mail/sympa.nix            |  2 +-
 nixos/modules/services/mail/zeyple.nix           |  2 +-
 nixos/modules/services/monitoring/parsedmarc.nix |  2 +-
 nixos/modules/services/web-apps/discourse.nix    | 12 ++++++++----
 nixos/modules/services/web-apps/mastodon.nix     |  2 +-
 nixos/modules/services/web-apps/peertube.nix     |  2 +-
 nixos/tests/alps.nix                             | 13 ++++++++-----
 nixos/tests/discourse.nix                        |  8 ++++----
 nixos/tests/mailman.nix                          |  4 ++--
 nixos/tests/matrix/synapse.nix                   |  7 +++----
 nixos/tests/postfix.nix                          | 12 +++++++-----
 nixos/tests/public-inbox.nix                     |  2 +-
 nixos/tests/rspamd.nix                           |  2 +-
 nixos/tests/schleuder.nix                        | 16 +++++++++-------
 18 files changed, 59 insertions(+), 48 deletions(-)

diff --git a/nixos/modules/services/mail/mailman.md b/nixos/modules/services/mail/mailman.md
index b36ce69392c5..b1eed2e55581 100644
--- a/nixos/modules/services/mail/mailman.md
+++ b/nixos/modules/services/mail/mailman.md
@@ -14,12 +14,14 @@ For a basic configuration with Postfix as the MTA, the following settings are su
 {
   services.postfix = {
     enable = true;
-    relayDomains = [ "hash:/var/lib/mailman/data/postfix_domains" ];
-    sslCert = config.security.acme.certs."lists.example.org".directory + "/full.pem";
-    sslKey = config.security.acme.certs."lists.example.org".directory + "/key.pem";
     config = {
       transport_maps = [ "hash:/var/lib/mailman/data/postfix_lmtp" ];
       local_recipient_maps = [ "hash:/var/lib/mailman/data/postfix_lmtp" ];
+      relay_domains = [ "hash:/var/lib/mailman/data/postfix_domains" ];
+      smtpd_tls_chain_files = [
+        config.security.acme.certs."lists.example.org".directory + "/full.pem"
+        config.security.acme.certs."lists.example.org".directory + "/key.pem"
+      ];
     };
   };
   services.mailman = {
diff --git a/nixos/modules/services/mail/mailman.nix b/nixos/modules/services/mail/mailman.nix
index 29788fba4ba5..3a18d097b73f 100644
--- a/nixos/modules/services/mail/mailman.nix
+++ b/nixos/modules/services/mail/mailman.nix
@@ -554,9 +554,9 @@ in
     ];
 
     services.postfix = lib.mkIf cfg.enablePostfix {
-      recipientDelimiter = "+"; # bake recipient addresses in mail envelopes via VERP
       config = {
         owner_request_special = "no"; # Mailman handles -owner addresses on its own
+        recipient_delimiter = "+"; # bake recipient addresses in mail envelopes via VERP
       };
     };
 
diff --git a/nixos/modules/services/mail/mlmmj.nix b/nixos/modules/services/mail/mlmmj.nix
index 2d0bf1291e0d..9506dfdb66ee 100644
--- a/nixos/modules/services/mail/mlmmj.nix
+++ b/nixos/modules/services/mail/mlmmj.nix
@@ -120,7 +120,10 @@ in
 
     services.postfix = {
       enable = true;
-      recipientDelimiter = "+";
+      config = {
+        recipient_delimiter = "+";
+        propagate_unmatched_extensions = "virtual";
+      };
       masterConfig.mlmmj = {
         type = "unix";
         private = true;
@@ -140,8 +143,6 @@ in
 
       extraAliases = concatMapLines (alias cfg.listDomain) cfg.mailLists;
 
-      extraConfig = "propagate_unmatched_extensions = virtual";
-
       virtual = concatMapLines (virtual cfg.listDomain) cfg.mailLists;
       transport = concatMapLines (transport cfg.listDomain) cfg.mailLists;
     };
diff --git a/nixos/modules/services/mail/schleuder.nix b/nixos/modules/services/mail/schleuder.nix
index d5dd9091e674..7fdf43111915 100644
--- a/nixos/modules/services/mail/schleuder.nix
+++ b/nixos/modules/services/mail/schleuder.nix
@@ -115,9 +115,7 @@ in
           flags=DRhu user=schleuder argv=/${pkgs.schleuder}/bin/schleuder work ''${recipient}
       '';
       transport = lib.mkIf (cfg.lists != [ ]) (postfixMap (lib.genAttrs cfg.lists (_: "schleuder:")));
-      extraConfig = ''
-        schleuder_destination_recipient_limit = 1
-      '';
+      config.schleuder_destination_recipient_limit = 1;
       # review: does this make sense?
       localRecipients = lib.mkIf (cfg.lists != [ ]) cfg.lists;
     };
diff --git a/nixos/modules/services/mail/sympa.nix b/nixos/modules/services/mail/sympa.nix
index f3bea32a7a9a..bfa2f38773d5 100644
--- a/nixos/modules/services/mail/sympa.nix
+++ b/nixos/modules/services/mail/sympa.nix
@@ -585,8 +585,8 @@ in
 
     services.postfix = lib.mkIf (cfg.mta.type == "postfix") {
       enable = true;
-      recipientDelimiter = "+";
       config = {
+        recipient_delimiter = "+";
         virtual_alias_maps = [ "hash:${dataDir}/virtual.sympa" ];
         virtual_mailbox_maps = [
           "hash:${dataDir}/transport.sympa"
diff --git a/nixos/modules/services/mail/zeyple.nix b/nixos/modules/services/mail/zeyple.nix
index dfc8d7ff3a50..a763c0aa106b 100644
--- a/nixos/modules/services/mail/zeyple.nix
+++ b/nixos/modules/services/mail/zeyple.nix
@@ -128,6 +128,6 @@ in
         -o smtpd_authorized_xforward_hosts=127.0.0.0/8,[::1]/128
     '';
 
-    services.postfix.extraConfig = "content_filter = zeyple";
+    services.postfix.config.content_filter = "zeyple";
   };
 }
diff --git a/nixos/modules/services/monitoring/parsedmarc.nix b/nixos/modules/services/monitoring/parsedmarc.nix
index 7b3f8bc34ac5..223290fbf5a5 100644
--- a/nixos/modules/services/monitoring/parsedmarc.nix
+++ b/nixos/modules/services/monitoring/parsedmarc.nix
@@ -427,9 +427,9 @@ in
 
     services.postfix = lib.mkIf cfg.provision.localMail.enable {
       enable = true;
-      origin = cfg.provision.localMail.hostname;
       config = {
         myhostname = cfg.provision.localMail.hostname;
+        myorigin = cfg.provision.localMail.hostname;
         mydestination = cfg.provision.localMail.hostname;
       };
     };
diff --git a/nixos/modules/services/web-apps/discourse.nix b/nixos/modules/services/web-apps/discourse.nix
index 27321686bf84..a0a24ba96a87 100644
--- a/nixos/modules/services/web-apps/discourse.nix
+++ b/nixos/modules/services/web-apps/discourse.nix
@@ -1076,19 +1076,23 @@ in
 
     services.postfix = lib.mkIf cfg.mail.incoming.enable {
       enable = true;
-      sslCert = lib.optionalString (cfg.sslCertificate != null) cfg.sslCertificate;
-      sslKey = lib.optionalString (cfg.sslCertificateKey != null) cfg.sslCertificateKey;
 
-      origin = cfg.hostname;
-      relayDomains = [ cfg.hostname ];
       config = {
         smtpd_recipient_restrictions = "check_policy_service unix:private/discourse-policy";
         append_dot_mydomain = lib.mkDefault false;
         compatibility_level = "2";
         smtputf8_enable = false;
         smtpd_banner = lib.mkDefault "ESMTP server";
+        smtpd_tls_chain_files =
+          lib.optionals (cfg.sslCertificate != null && cfg.sslCertificateKey != null)
+            [
+              cfg.sslCertificateKey
+              cfg.sslCertificate
+            ];
         myhostname = lib.mkDefault cfg.hostname;
         mydestination = lib.mkDefault "localhost";
+        myorigin = cfg.hostname;
+        relay_domains = [ cfg.hostname ];
       };
       transport = ''
         ${cfg.hostname} discourse-mail-receiver:
diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
index 0c0f6cc31732..c9ed0f21da06 100644
--- a/nixos/modules/services/web-apps/mastodon.nix
+++ b/nixos/modules/services/web-apps/mastodon.nix
@@ -1100,7 +1100,7 @@ in
 
         services.postfix = lib.mkIf (cfg.smtp.createLocally && cfg.smtp.host == "127.0.0.1") {
           enable = true;
-          hostname = lib.mkDefault "${cfg.localDomain}";
+          config.myhostname = lib.mkDefault "${cfg.localDomain}";
         };
 
         services.redis.servers.mastodon = lib.mkIf redisActuallyCreateLocally (
diff --git a/nixos/modules/services/web-apps/peertube.nix b/nixos/modules/services/web-apps/peertube.nix
index 2afac3990f16..ed3eceac5fd5 100644
--- a/nixos/modules/services/web-apps/peertube.nix
+++ b/nixos/modules/services/web-apps/peertube.nix
@@ -959,7 +959,7 @@ in
 
     services.postfix = lib.mkIf cfg.smtp.createLocally {
       enable = true;
-      hostname = lib.mkDefault "${cfg.localDomain}";
+      config.myhostname = lib.mkDefault "${cfg.localDomain}";
     };
 
     users.users = lib.mkMerge [
diff --git a/nixos/tests/alps.nix b/nixos/tests/alps.nix
index 0ea9ea46e5ac..61c1391ab583 100644
--- a/nixos/tests/alps.nix
+++ b/nixos/tests/alps.nix
@@ -27,11 +27,14 @@ in
         enable = true;
         enableSubmission = true;
         enableSubmissions = true;
-        tlsTrustedAuthorities = "${certs.ca.cert}";
-        config.smtpd_tls_chain_files = [
-          "${certs.${domain}.key}"
-          "${certs.${domain}.cert}"
-        ];
+
+        config = {
+          smtp_tls_CAfile = "${certs.ca.cert}";
+          smtpd_tls_chain_files = [
+            "${certs.${domain}.key}"
+            "${certs.${domain}.cert}"
+          ];
+        };
       };
       services.dovecot2 = {
         enable = true;
diff --git a/nixos/tests/discourse.nix b/nixos/tests/discourse.nix
index cff71f17a134..3506510b862f 100644
--- a/nixos/tests/discourse.nix
+++ b/nixos/tests/discourse.nix
@@ -107,13 +107,13 @@ in
 
       services.postfix = {
         enable = true;
-        origin = clientDomain;
-        relayDomains = [ clientDomain ];
         config = {
           compatibility_level = "2";
-          smtpd_banner = "ESMTP server";
+          mydestination = [ clientDomain ];
           myhostname = clientDomain;
-          mydestination = clientDomain;
+          origin = clientDomain;
+          relay_domains = [ clientDomain ];
+          smtpd_banner = "ESMTP server";
         };
       };
 
diff --git a/nixos/tests/mailman.nix b/nixos/tests/mailman.nix
index c513c1ed29d3..8338d552f5d7 100644
--- a/nixos/tests/mailman.nix
+++ b/nixos/tests/mailman.nix
@@ -13,11 +13,11 @@
       services.mailman.webHosts = [ "example.com" ];
 
       services.postfix.enable = true;
-      services.postfix.destination = [
+      services.postfix.config.mydestination = [
         "example.com"
         "example.net"
       ];
-      services.postfix.relayDomains = [ "hash:/var/lib/mailman/data/postfix_domains" ];
+      services.postfix.config.relay_domains = [ "hash:/var/lib/mailman/data/postfix_domains" ];
       services.postfix.config.local_recipient_maps = [
         "hash:/var/lib/mailman/data/postfix_lmtp"
         "proxy:unix:passwd.byname"
diff --git a/nixos/tests/matrix/synapse.nix b/nixos/tests/matrix/synapse.nix
index a1c0ba231e17..88a34487242a 100644
--- a/nixos/tests/matrix/synapse.nix
+++ b/nixos/tests/matrix/synapse.nix
@@ -182,16 +182,15 @@ in
 
         services.postfix = {
           enable = true;
-          hostname = "${mailerDomain}";
-          # open relay for subnet
-          networksStyle = "subnet";
           enableSubmission = true;
-          tlsTrustedAuthorities = "${mailerCerts.ca.cert}";
 
           # blackhole transport
           transport = "example.com discard:silently";
 
           config = {
+            myhostname = "${mailerDomain}";
+            # open relay for subnet
+            mynetworks_style = "subnet";
             debug_peer_level = "10";
             smtpd_relay_restrictions = [
               "permit_mynetworks"
diff --git a/nixos/tests/postfix.nix b/nixos/tests/postfix.nix
index 36a2b03469d6..af63a7a4d8a7 100644
--- a/nixos/tests/postfix.nix
+++ b/nixos/tests/postfix.nix
@@ -13,11 +13,13 @@ import ./make-test-python.nix {
         enable = true;
         enableSubmission = true;
         enableSubmissions = true;
-        tlsTrustedAuthorities = "${certs.ca.cert}";
-        config.smtpd_tls_chain_files = [
-          certs.${domain}.key
-          certs.${domain}.cert
-        ];
+        config = {
+          smtp_tls_CAfile = "${certs.ca.cert}";
+          smtpd_tls_chain_files = [
+            certs.${domain}.key
+            certs.${domain}.cert
+          ];
+        };
         submissionsOptions = {
           smtpd_sasl_auth_enable = "yes";
           smtpd_client_restrictions = "permit";
diff --git a/nixos/tests/public-inbox.nix b/nixos/tests/public-inbox.nix
index 23163f0bc982..f0d9ecaea706 100644
--- a/nixos/tests/public-inbox.nix
+++ b/nixos/tests/public-inbox.nix
@@ -166,7 +166,7 @@ in
         setSendmail = true;
         #sslCert = "${tls-cert}/cert.pem";
         #sslKey = "${tls-cert}/key.pem";
-        recipientDelimiter = "+";
+        config.recipient_delimiter = "+";
       };
 
       environment.systemPackages = [
diff --git a/nixos/tests/rspamd.nix b/nixos/tests/rspamd.nix
index 7dcfe959931e..79429eaa459f 100644
--- a/nixos/tests/rspamd.nix
+++ b/nixos/tests/rspamd.nix
@@ -293,7 +293,7 @@ in
       };
       services.postfix = {
         enable = true;
-        destination = [ "example.com" ];
+        config.mydestination = [ "example.com" ];
       };
       services.rspamd = {
         enable = true;
diff --git a/nixos/tests/schleuder.nix b/nixos/tests/schleuder.nix
index 051acd799d04..b42006729f26 100644
--- a/nixos/tests/schleuder.nix
+++ b/nixos/tests/schleuder.nix
@@ -11,13 +11,15 @@ in
       services.postfix = {
         enable = true;
         enableSubmission = true;
-        tlsTrustedAuthorities = "${certs.ca.cert}";
-        config.smtpd_tls_chain_files = [
-          "${certs.${domain}.key}"
-          "${certs.${domain}.cert}"
-        ];
-        inherit domain;
-        destination = [ domain ];
+        config = {
+          mydomain = domain;
+          destination = domain;
+          smtp_tls_CAfile = "${certs.ca.cert}";
+          smtpd_tls_chain_files = [
+            "${certs.${domain}.key}"
+            "${certs.${domain}.cert}"
+          ];
+        };
         localRecipients = [
           "root"
           "alice"
