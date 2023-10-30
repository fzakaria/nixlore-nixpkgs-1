From: =?utf-8?q?Erin=E2=80=84Yuki=E2=80=89Schlarb?= <erin-dev@ninetailed.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] jitsi-meet: Also enable the jitsi_session module in Prosody as the other Jitsi modules depend on it
Date: Mon, 30 Oct 2023 16:50:59 +0000
Message-ID: <264400.patch.d6827fc7d178@nixpkgs.nixlore.dev>
In-Reply-To: <264400@nixpkgs.nixlore.dev>
References: <264400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264400/commits/d6827fc7d1788ab0e3cf7edb438eed26b2318c33
X-GitHub-Login: ntninja
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At least room_metadata is confirmed to not do anything unless this module is also enabled: https://github.com/jitsi/jitsi-meet/issues/14001#issuecomment-1786167165
---
 nixos/modules/services/web-apps/jitsi-meet.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/jitsi-meet.nix b/nixos/modules/services/web-apps/jitsi-meet.nix
index e544245a0dc2..41ee76866267 100644
--- a/nixos/modules/services/web-apps/jitsi-meet.nix
+++ b/nixos/modules/services/web-apps/jitsi-meet.nix
@@ -215,7 +215,7 @@ in
           #-- muc_room_cache_size = 1000
         }
       ];
-      extraModules = [ "conference_duration" "pubsub" "room_metadata" "speakerstats" ];
+      extraModules = [ "conference_duration" "jitsi_session" "pubsub" "room_metadata" "speakerstats" ];
       extraPluginPaths = [ "${pkgs.jitsi-meet-prosody}/share/prosody-plugins" ];
       extraConfig = lib.mkMerge [ (mkAfter ''
         Component "focus.${cfg.hostName}" "client_proxy"
