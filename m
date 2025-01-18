From: "elratt0r" <6256988+elratt0r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cockpit: fix listen port (#371245)
Date: Sat, 18 Jan 2025 22:11:29 +0000
Message-ID: <374897.patch.bd7d63f90ab4@nixpkgs.nixlore.dev>
In-Reply-To: <374897@nixpkgs.nixlore.dev>
References: <374897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374897/commits/bd7d63f90ab4e903b1fb807d2267256e8958fce5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c460b15aa0aafa68dab1f8b48f2d9b9392e62457)
---
 nixos/modules/services/monitoring/cockpit.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/monitoring/cockpit.nix b/nixos/modules/services/monitoring/cockpit.nix
index 31620b31eb31..0ea4a5c163f8 100644
--- a/nixos/modules/services/monitoring/cockpit.nix
+++ b/nixos/modules/services/monitoring/cockpit.nix
@@ -55,6 +55,7 @@ in {
 
     systemd.packages = [ cfg.package ];
     systemd.sockets.cockpit.wantedBy = [ "multi-user.target" ];
+    systemd.sockets.cockpit.listenStreams = [ "" (toString cfg.port) ];
 
     systemd.tmpfiles.rules = [ # From $out/lib/tmpfiles.d/cockpit-tmpfiles.conf
       "C /run/cockpit/inactive.motd 0640 root root - ${cfg.package}/share/cockpit/motd/inactive.motd"
