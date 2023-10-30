From: =?utf-8?q?Erin=E2=80=84Yuki=E2=80=89Schlarb?= <erin-dev@ninetailed.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] jitsi-meet: Instantiate extra Jitsi Meet components
Date: Mon, 30 Oct 2023 16:50:58 +0000
Message-ID: <264400.patch.429430869469@nixpkgs.nixlore.dev>
In-Reply-To: <264400@nixpkgs.nixlore.dev>
References: <264400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264400/commits/429430869469a2d8d9899d4cab4679ce4371c2cd
X-GitHub-Login: ntninja
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Docker image does this and it at least makes the speaker stats work in the UI (bug fix) and also is also part of the prerequirements for enabling the Whiteboard
---
 nixos/modules/services/web-apps/jitsi-meet.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/nixos/modules/services/web-apps/jitsi-meet.nix b/nixos/modules/services/web-apps/jitsi-meet.nix
index 0533540e866b..e544245a0dc2 100644
--- a/nixos/modules/services/web-apps/jitsi-meet.nix
+++ b/nixos/modules/services/web-apps/jitsi-meet.nix
@@ -220,6 +220,15 @@ in
       extraConfig = lib.mkMerge [ (mkAfter ''
         Component "focus.${cfg.hostName}" "client_proxy"
           target_address = "focus@auth.${cfg.hostName}"
+
+        Component "speakerstats.${cfg.hostName}" "speakerstats_component"
+          muc_component = "conference.${cfg.hostName}"
+
+        Component "conferenceduration.${cfg.hostName}" "conference_duration_component"
+          muc_component = "conference.${cfg.hostName}"
+
+        Component "metadata.${cfg.hostName}" "room_metadata_component"
+          muc_component = "conference.${cfg.hostName}"
         '')
         (mkBefore ''
           cross_domain_websocket = true;
@@ -237,6 +246,11 @@ in
           smacks_hibernation_time = 60
           smacks_max_hibernated_sessions = 1
           smacks_max_old_sessions = 1
+
+          room_metadata_component = "metadata.${cfg.hostName}"
+          main_muc = "conference.${cfg.hostName}"
+          speakerstats_component = "speakerstats.${cfg.hostName}"
+          conference_duration_component = "conferenceduration.${cfg.hostName}"
         '';
         ssl = {
           cert = "/var/lib/jitsi-meet/jitsi-meet.crt";
