From: "Emery Hemingway" <emery@slow.janky.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/opensmtpd: explicit permissions for /var/spool/smtpd/queue
Date: Tue, 13 May 2025 08:46:00 +0000
Message-ID: <406710.patch.d06b10f75731@nixpkgs.nixlore.dev>
In-Reply-To: <406710@nixpkgs.nixlore.dev>
References: <406710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406710/commits/d06b10f75731cd4aa6fb13cf3bd5d244886f03aa
X-GitHub-Login: notehmry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/mail/opensmtpd.nix | 26 ++++++++++++++++++-----
 1 file changed, 21 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/mail/opensmtpd.nix b/nixos/modules/services/mail/opensmtpd.nix
index 9db7d78b7cad..ba5226351a57 100644
--- a/nixos/modules/services/mail/opensmtpd.nix
+++ b/nixos/modules/services/mail/opensmtpd.nix
@@ -121,11 +121,27 @@ in
       }
     );
 
-    systemd.tmpfiles.rules = [
-      "d /var/spool/smtpd 711 root - - -"
-      "d /var/spool/smtpd/offline 770 root smtpq - -"
-      "d /var/spool/smtpd/purge 700 smtpq root - -"
-    ];
+    systemd.tmpfiles.settings.opensmtpd = {
+      "/var/spool/smtpd".d = {
+        mode = "0711";
+        user = "root";
+      };
+      "/var/spool/smtpd/offline".d = {
+        mode = "0770";
+        user = "root";
+        group = "smtpq";
+      };
+      "/var/spool/smtpd/purge".d = {
+        mode = "0700";
+        user = "smtpq";
+        group = "root";
+      };
+      "/var/spool/smtpd/queue".d = {
+        mode = "0700";
+        user = "smtpq";
+        group = "root";
+      };
+    };
 
     systemd.services.opensmtpd =
       let
