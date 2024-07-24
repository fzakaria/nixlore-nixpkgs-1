From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/mailpit: fix defaults for listen/smtp
Date: Wed, 24 Jul 2024 13:55:55 +0000
Message-ID: <329657.patch.f07601ce07a1@nixpkgs.nixlore.dev>
In-Reply-To: <329657@nixpkgs.nixlore.dev>
References: <329657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329657/commits/f07601ce07a1a2c5c9e456b10971487c246add29
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/mail/mailpit.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/mail/mailpit.nix b/nixos/modules/services/mail/mailpit.nix
index d8eb138d7865..6bc368e91f5f 100644
--- a/nixos/modules/services/mail/mailpit.nix
+++ b/nixos/modules/services/mail/mailpit.nix
@@ -59,14 +59,14 @@ in
             '';
           };
           listen = mkOption {
-            default = "0.0.0.0:8025";
+            default = "127.0.0.1:8025";
             type = types.str;
             description = ''
               HTTP bind interface and port for UI.
             '';
           };
           smtp = mkOption {
-            default = "0.0.0.0:1025";
+            default = "127.0.0.1:1025";
             type = types.str;
             description = ''
               SMTP bind interface and port.
