From: "tu-maurice" <madmaurice@zom.bi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tasks/network-interfaces: Disable network-local-commands service if unnecessary
Date: Sat, 31 Aug 2024 13:28:11 +0000
Message-ID: <338622.patch.a7ef1254e61d@nixpkgs.nixlore.dev>
In-Reply-To: <338622@nixpkgs.nixlore.dev>
References: <338622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338622/commits/a7ef1254e61d9cdccc6096778c8fcc640059aabd
X-GitHub-Login: tu-maurice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the localCommands variable is empty this service does nothing, but
runs anyway. We can disable it in these cases.
---
 nixos/modules/tasks/network-interfaces.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
index 7e3e24c727b2..570ed4cea134 100644
--- a/nixos/modules/tasks/network-interfaces.nix
+++ b/nixos/modules/tasks/network-interfaces.nix
@@ -1446,6 +1446,7 @@ in
 
     systemd.services = {
       network-local-commands = {
+        enable = (cfg.localCommands != "");
         description = "Extra networking commands.";
         before = [ "network.target" ];
         wantedBy = [ "network.target" ];
