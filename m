From: "Gautier DI FOLCO" <gautier.difolco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/prometheus.alertmanagerIrcRelay: fix network-online.target ordering but not depending warning
Date: Mon, 30 Jun 2025 10:27:06 +0000
Message-ID: <421206.patch.fa645578068c@nixpkgs.nixlore.dev>
In-Reply-To: <421206@nixpkgs.nixlore.dev>
References: <421206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421206/commits/fa645578068cbc9ddaa27e7bcca9ef9e9ad4c9db
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c689716d48cfa92995ccee73e04cef402ac13965)
---
 .../services/monitoring/prometheus/alertmanager-irc-relay.nix    | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/monitoring/prometheus/alertmanager-irc-relay.nix b/nixos/modules/services/monitoring/prometheus/alertmanager-irc-relay.nix
index c0268941dde7..a5659c3bfbd9 100644
--- a/nixos/modules/services/monitoring/prometheus/alertmanager-irc-relay.nix
+++ b/nixos/modules/services/monitoring/prometheus/alertmanager-irc-relay.nix
@@ -58,6 +58,7 @@ in
 
       wantedBy = [ "multi-user.target" ];
       after = [ "network-online.target" ];
+      wants = [ "network-online.target" ];
 
       serviceConfig = {
         ExecStart = ''
