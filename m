From: "Matthieu C." <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] services.immich: use 'immich' as syslog identifier
Date: Tue, 22 Oct 2024 21:55:57 +0000
Message-ID: <350551.patch.2e626856f5bd@nixpkgs.nixlore.dev>
In-Reply-To: <350551@nixpkgs.nixlore.dev>
References: <350551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350551/commits/2e626856f5bd7004a6e50f7cbd4487a2202f8c8b
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seeing 'immich' instead of the generic 'server' in journalctl is more understandable
---
 nixos/modules/services/web-apps/immich.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
index 7973adccb796..4222b52515e5 100644
--- a/nixos/modules/services/web-apps/immich.nix
+++ b/nixos/modules/services/web-apps/immich.nix
@@ -282,6 +282,7 @@ in
         ExecStart = lib.getExe cfg.package;
         EnvironmentFile = mkIf (cfg.secretsFile != null) cfg.secretsFile;
         StateDirectory = "immich";
+        SyslogIdentifier = "immich";
         RuntimeDirectory = "immich";
         User = cfg.user;
         Group = cfg.group;
