From: =?utf-8?q?Erin=E2=80=84Yuki=E2=80=89Schlarb?= <erin-dev@ninetailed.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] jitsi-meet: Add Jitsi conference MUC settings from official Docker image
Date: Mon, 30 Oct 2023 16:50:57 +0000
Message-ID: <264400.patch.08862365a0fa@nixpkgs.nixlore.dev>
In-Reply-To: <264400@nixpkgs.nixlore.dev>
References: <264400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264400/commits/08862365a0fa73c1b494c73f8efc32c849792431
X-GitHub-Login: ntninja
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/jitsi-meet.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/nixos/modules/services/web-apps/jitsi-meet.nix b/nixos/modules/services/web-apps/jitsi-meet.nix
index 0e491d75dd25..0533540e866b 100644
--- a/nixos/modules/services/web-apps/jitsi-meet.nix
+++ b/nixos/modules/services/web-apps/jitsi-meet.nix
@@ -193,7 +193,14 @@ in
           roomDefaultPublicJids = true;
           extraConfig = ''
             storage = "memory"
+            muc_password_whitelist = {
+              "focus@auth.${cfh.hostName}"
+            }
           '';
+          #Note: Configuration is missing "muc_meeting_id", "polls",
+          #      "muc_domain_mapper" and "muc_password_whitelist"
+          #      modules, but Prosody doesn’t provide an extraModules
+          #      key to conviniently add those to the config
         }
         {
           domain = "internal.${cfg.hostName}";
