From: =?utf-8?q?Lennart_M=C3=BChlenmeier?= <lennart@cope.cool>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/services.prometheus.alertmanagerIrcRelay: fix `network-online.target`
Date: Wed, 30 Apr 2025 17:36:19 +0000
Message-ID: <403118.patch.5181707961ab@nixpkgs.nixlore.dev>
In-Reply-To: <403118@nixpkgs.nixlore.dev>
References: <403118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403118/commits/5181707961ab288093475dded056863d6b4a6efc
X-GitHub-Login: lennartmueh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For months this module gave me the following evaluation warning:

> evaluation warning: alertmanager-irc-relay.service is ordered after
'network-online.target' but doesn't depend on it

Changing `network-online.target` to `network.target` fixes this faulty
behaviour. I tested this patch, the warning disappeared, everything
works fine.
---
 .../services/monitoring/prometheus/alertmanager-irc-relay.nix   | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/prometheus/alertmanager-irc-relay.nix b/nixos/modules/services/monitoring/prometheus/alertmanager-irc-relay.nix
index c0268941dde7..51b9e61b9ade 100644
--- a/nixos/modules/services/monitoring/prometheus/alertmanager-irc-relay.nix
+++ b/nixos/modules/services/monitoring/prometheus/alertmanager-irc-relay.nix
@@ -57,7 +57,7 @@ in
       description = "Alertmanager IRC Relay";
 
       wantedBy = [ "multi-user.target" ];
-      after = [ "network-online.target" ];
+      after = [ "network.target" ];
 
       serviceConfig = {
         ExecStart = ''
