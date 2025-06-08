From: "Izorkin" <izorkin@elven.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/gitea/mailer: update example configuration
Date: Sun, 08 Jun 2025 09:53:00 +0000
Message-ID: <414965.patch.0f54833e69df@nixpkgs.nixlore.dev>
In-Reply-To: <414965@nixpkgs.nixlore.dev>
References: <414965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414965/commits/0f54833e69df0b991226cad6a1c8e50c2ac5147d
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated the email configuration example, as the previous example
did not work.
---
 nixos/modules/services/misc/gitea.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
index f6cccd13f822..3293094f994f 100644
--- a/nixos/modules/services/misc/gitea.nix
+++ b/nixos/modules/services/misc/gitea.nix
@@ -411,9 +411,11 @@ in
             };
             mailer = {
               ENABLED = true;
-              MAILER_TYPE = "sendmail";
-              FROM = "do-not-reply@example.org";
-              SENDMAIL_PATH = "''${pkgs.system-sendmail}/bin/sendmail";
+              PROTOCOL = "smtp+starttls";
+              SMTP_ADDR = "smtp.example.org";
+              SMTP_PORT = "587";
+              FROM = "Gitea Service <do-not-reply@example.org>";
+              USER = "do-not-reply@example.org";
             };
             other = {
               SHOW_FOOTER_VERSION = false;
