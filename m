From: "kalle" <kallistoteles@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/thinkfan: add setting the thinkfan service failed from time to time on my t440s, so I added restart on fail to the systemd service.
Date: Fri, 01 Dec 2023 06:34:28 +0000
Message-ID: <271376.patch.f1e6c6641eaa@nixpkgs.nixlore.dev>
In-Reply-To: <271376@nixpkgs.nixlore.dev>
References: <271376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271376/commits/f1e6c6641eaabd157e32ba9ada57363b07daded9
X-GitHub-Login: kallistoteles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/thinkfan.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/hardware/thinkfan.nix b/nixos/modules/services/hardware/thinkfan.nix
index 8fa7b456f20e..cca35f492b8e 100644
--- a/nixos/modules/services/hardware/thinkfan.nix
+++ b/nixos/modules/services/hardware/thinkfan.nix
@@ -217,6 +217,8 @@ in {
 
     systemd.services = {
       thinkfan.environment.THINKFAN_ARGS = escapeShellArgs ([ "-c" configFile ] ++ cfg.extraArgs);
+      thinkfan.serviceConfig.Restart = "on-failure";
+      thinkfan.serviceConfig.RestartSec = "30s";
 
       # must be added manually, see issue #81138
       thinkfan.wantedBy = [ "multi-user.target" ];
