From: "Sleeping-Donut" <21991990+Sleeping-Donut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/ombi: replace explicit bin path with getExe function
Date: Wed, 02 Oct 2024 01:22:06 +0000
Message-ID: <345814.patch.5d0b78289d3f@nixpkgs.nixlore.dev>
In-Reply-To: <345814@nixpkgs.nixlore.dev>
References: <345814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345814/commits/5d0b78289d3f79300f88b5b4e4c951b79904bf76
X-GitHub-Login: Sleeping-Donut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Anderson Torres <torres.anderson.85@protonmail.com>
---
 nixos/modules/services/misc/ombi.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/ombi.nix b/nixos/modules/services/misc/ombi.nix
index fce22e4daf3a..89d8b5c53763 100644
--- a/nixos/modules/services/misc/ombi.nix
+++ b/nixos/modules/services/misc/ombi.nix
@@ -60,7 +60,7 @@ in {
         Type = "simple";
         User = cfg.user;
         Group = cfg.group;
-        ExecStart = "${cfg.package}/bin/Ombi --storage '${cfg.dataDir}' --host 'http://*:${toString cfg.port}'";
+        ExecStart = "${lib.getExe cfg.package} --storage '${cfg.dataDir}' --host 'http://*:${toString cfg.port}'";
         Restart = "on-failure";
       };
     };
