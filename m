From: "Jordan Williams" <jordan@jwillikers.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/shairport-sync: restart the systemd service on failure
Date: Tue, 19 Nov 2024 12:38:53 +0000
Message-ID: <357253.patch.dde8ee11792f@nixpkgs.nixlore.dev>
In-Reply-To: <357253@nixpkgs.nixlore.dev>
References: <357253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357253/commits/dde8ee11792fcc2063146c15bb1c3e0976841879
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This ensures shairport-sync is running, even after crashes.
---
 nixos/modules/services/networking/shairport-sync.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/networking/shairport-sync.nix b/nixos/modules/services/networking/shairport-sync.nix
index 43363185469d..1ca83493ecfc 100644
--- a/nixos/modules/services/networking/shairport-sync.nix
+++ b/nixos/modules/services/networking/shairport-sync.nix
@@ -103,6 +103,7 @@ in
           User = cfg.user;
           Group = cfg.group;
           ExecStart = "${lib.getExe cfg.package} ${cfg.arguments}";
+          Restart = "on-failure";
           RuntimeDirectory = "shairport-sync";
         };
       };
