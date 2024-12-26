From: =?utf-8?q?L=C3=A9o_Gaspard?= <leo@gaspard.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/opensmtpd: fix opensmtpd-rspamd test
Date: Thu, 26 Dec 2024 11:39:38 +0000
Message-ID: <368307.patch.cca40e28c8cc@nixpkgs.nixlore.dev>
In-Reply-To: <368307@nixpkgs.nixlore.dev>
References: <368307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368307/commits/cca40e28c8ccda8fbb0a3f303190a633430980b1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c340fd898c78d96ff69781af4388318c44537cf2)
---
 nixos/tests/opensmtpd-rspamd.nix | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/nixos/tests/opensmtpd-rspamd.nix b/nixos/tests/opensmtpd-rspamd.nix
index 58b0e3b3414d..20f530f99b94 100644
--- a/nixos/tests/opensmtpd-rspamd.nix
+++ b/nixos/tests/opensmtpd-rspamd.nix
@@ -29,12 +29,8 @@ import ./make-test-python.nix {
               "${pkgs.dovecot}/libexec/dovecot/deliver -d %{user.username}"
             match from any for local action dovecot_deliver
 
-            action do_relay relay
-            # DO NOT DO THIS IN PRODUCTION!
-            # Setting up authentication requires a certificate which is painful in
-            # a test environment, but THIS WOULD BE DANGEROUS OUTSIDE OF A
-            # WELL-CONTROLLED ENVIRONMENT!
-            match from any for any action do_relay
+            action relay_smtp2 relay host "smtp://192.168.1.2"
+            match from any for any action relay_smtp2
           '';
         };
         services.dovecot2 = {
@@ -107,7 +103,7 @@ import ./make-test-python.nix {
               import smtplib, sys
 
               with smtplib.SMTP('192.168.1.1') as smtp:
-                smtp.sendmail('alice@[192.168.1.1]', 'bob@[192.168.1.2]', """
+                smtp.sendmail('alice@smtp1', 'bob@smtp2', """
                   From: alice@smtp1
                   To: bob@smtp2
                   Subject: Test
