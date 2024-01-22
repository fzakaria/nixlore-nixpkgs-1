From: "Jade Lovelace" <software@lfcode.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/33] nixos/bitwarden-directory-connector-cli: fix bitwarden-directory-connector-cli under network-online dep fix
Date: Mon, 22 Jan 2024 05:30:36 +0000
Message-ID: <282795.patch.3fc69eced927@nixpkgs.nixlore.dev>
In-Reply-To: <282795@nixpkgs.nixlore.dev>
References: <282795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282795/commits/3fc69eced927db979317f0f8b69d5764f52d5736
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/security/bitwarden-directory-connector-cli.nix      | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/security/bitwarden-directory-connector-cli.nix b/nixos/modules/services/security/bitwarden-directory-connector-cli.nix
index 18c02e22fd7e..461c20c2a82c 100644
--- a/nixos/modules/services/security/bitwarden-directory-connector-cli.nix
+++ b/nixos/modules/services/security/bitwarden-directory-connector-cli.nix
@@ -260,6 +260,7 @@ in {
       timers.bitwarden-directory-connector-cli = {
         description = "Sync timer for Bitwarden Directory Connector";
         wantedBy = ["timers.target"];
+        wants = ["network-online.target"];
         after = ["network-online.target"];
         timerConfig = {
           OnCalendar = cfg.interval;
