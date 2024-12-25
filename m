From: =?utf-8?q?L=C3=A9o_Gaspard?= <leo@gaspard.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/opensmtpd: run nixfmt as requested by ci
Date: Wed, 25 Dec 2024 20:00:43 +0000
Message-ID: <368176.patch.40f920569452@nixpkgs.nixlore.dev>
In-Reply-To: <368176@nixpkgs.nixlore.dev>
References: <368176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368176/commits/40f9205694524ee9166322cfead9493a959b5bca
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/mail/opensmtpd.nix |  8 +++--
 nixos/tests/opensmtpd.nix                 | 36 ++++++++++++-----------
 2 files changed, 24 insertions(+), 20 deletions(-)

diff --git a/nixos/modules/services/mail/opensmtpd.nix b/nixos/modules/services/mail/opensmtpd.nix
index d1f944ac88eb..2fc628a64aeb 100644
--- a/nixos/modules/services/mail/opensmtpd.nix
+++ b/nixos/modules/services/mail/opensmtpd.nix
@@ -113,11 +113,13 @@ in
       source = "${cfg.package}/bin/smtpctl";
     };
 
-    services.mail.sendmailSetuidWrapper = lib.mkIf cfg.setSendmail
-      (security.wrappers.smtpctl // {
+    services.mail.sendmailSetuidWrapper = lib.mkIf cfg.setSendmail (
+      security.wrappers.smtpctl
+      // {
         source = "${sendmail}/bin/sendmail";
         program = "sendmail";
-      });
+      }
+    );
 
     systemd.tmpfiles.rules = [
       "d /var/spool/smtpd 711 root - - -"
diff --git a/nixos/tests/opensmtpd.nix b/nixos/tests/opensmtpd.nix
index 483464362fa7..e1c26a7c6775 100644
--- a/nixos/tests/opensmtpd.nix
+++ b/nixos/tests/opensmtpd.nix
@@ -16,24 +16,26 @@ import ./make-test-python.nix {
             }
           ];
         };
-        environment.systemPackages = let
-          testSendmail = pkgs.writeScriptBin "test-sendmail" ''
-            #!/bin/sh
-            set -euxo pipefail
-            echo "========= SENDING" >&2
-            ${pkgs.system-sendmail}/bin/sendmail -v -f alice@smtp1 bob@smtp2 >&2 <<EOF
-            From: alice@smtp1
-            To: bob@smtp2
-            Subject: Sendmail Test
+        environment.systemPackages =
+          let
+            testSendmail = pkgs.writeScriptBin "test-sendmail" ''
+              #!/bin/sh
+              set -euxo pipefail
+              echo "========= SENDING" >&2
+              ${pkgs.system-sendmail}/bin/sendmail -v -f alice@smtp1 bob@smtp2 >&2 <<EOF
+              From: alice@smtp1
+              To: bob@smtp2
+              Subject: Sendmail Test
 
-            Hello World
-            EOF
-            echo "=========== FINISHED SENDING" >&2
-          '';
-        in [
-          pkgs.opensmtpd
-          testSendmail
-        ];
+              Hello World
+              EOF
+              echo "=========== FINISHED SENDING" >&2
+            '';
+          in
+          [
+            pkgs.opensmtpd
+            testSendmail
+          ];
         services.opensmtpd = {
           enable = true;
           extraServerArgs = [ "-v" ];
