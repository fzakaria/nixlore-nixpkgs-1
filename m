From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/authelia: start after `network-online.target`
Date: Sun, 03 Nov 2024 23:51:56 +0000
Message-ID: <353542.patch.c5450fcb4b7e@nixpkgs.nixlore.dev>
In-Reply-To: <353542@nixpkgs.nixlore.dev>
References: <353542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353542/commits/c5450fcb4b7e0f3d980b54e477e20de8a41c7645
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/authelia.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/security/authelia.nix b/nixos/modules/services/security/authelia.nix
index 1cc137341e11..bbd6bde5ebc1 100644
--- a/nixos/modules/services/security/authelia.nix
+++ b/nixos/modules/services/security/authelia.nix
@@ -308,7 +308,8 @@ in
         {
           description = "Authelia authentication and authorization server";
           wantedBy = [ "multi-user.target" ];
-          after = [ "network.target" ];
+          after = [ "network-online.target" ]; # Checks SMTP notifier creds during startup
+          wants = [ "network-online.target" ];
           environment =
             (lib.filterAttrs (_: v: v != null) {
               X_AUTHELIA_CONFIG_FILTERS = lib.mkIf (oidcJwksConfigFile != [ ]) "template";
