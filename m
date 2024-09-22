From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 50/64] nixos/opensmtpd: tmpfiles.rules -> tmpfiles.settings
Date: Sun, 22 Sep 2024 20:20:07 +0000
Message-ID: <343796.patch.eb6d66e3aea1@nixpkgs.nixlore.dev>
In-Reply-To: <343796@nixpkgs.nixlore.dev>
References: <343796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343796/commits/eb6d66e3aea10aad99a15fd0b4ff9a8347385d18
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/mail/opensmtpd.nix | 21 ++++++++++++++++-----
 1 file changed, 16 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/mail/opensmtpd.nix b/nixos/modules/services/mail/opensmtpd.nix
index 07cf189fb28e..317f0e3751b3 100644
--- a/nixos/modules/services/mail/opensmtpd.nix
+++ b/nixos/modules/services/mail/opensmtpd.nix
@@ -105,11 +105,22 @@ in {
     services.mail.sendmailSetuidWrapper = lib.mkIf cfg.setSendmail
       (security.wrappers.smtpctl // { program = "sendmail"; });
 
-    systemd.tmpfiles.rules = [
-      "d /var/spool/smtpd 711 root - - -"
-      "d /var/spool/smtpd/offline 770 root smtpq - -"
-      "d /var/spool/smtpd/purge 700 smtpq root - -"
-    ];
+    systemd.tmpfiles.settings."10-opensmtpd" = {
+      "/var/spool/smtpd".d = {
+        user = "root";
+        mode = "0711";
+      };
+      "/var/spool/smtpd/offline" = {
+        user = "root";
+        group = "smtpq";
+        mode = "0770";
+      };
+      "/var/spool/smtpd/purge" = {
+        user = "smtpq";
+        group = "root";
+        mode = "0700";
+      };
+    };
 
     systemd.services.opensmtpd = let
       procEnv = pkgs.buildEnv {
