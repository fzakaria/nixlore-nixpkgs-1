From: "merrkry" <merrkry@tsubasa.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/snapper: create subvols automatically
Date: Fri, 27 Dec 2024 00:34:48 +0000
Message-ID: <368449.patch.5c419f617cc2@nixpkgs.nixlore.dev>
In-Reply-To: <368449@nixpkgs.nixlore.dev>
References: <368449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368449/commits/5c419f617cc2f4423e7316340da5e06bf84a6882
X-GitHub-Login: merrkry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/snapper.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/services/misc/snapper.nix b/nixos/modules/services/misc/snapper.nix
index 42f782bcd6e1..1523658503f1 100644
--- a/nixos/modules/services/misc/snapper.nix
+++ b/nixos/modules/services/misc/snapper.nix
@@ -329,6 +329,10 @@ in
         unitConfig.ConditionPathExists = "/etc/snapper/configs/root";
       };
 
+      systemd.tmpfiles.rules = lib.mapAttrsToList (
+        configName: configOptions: "Q ${configOptions.SUBVOLUME}/.snapshots 0755 root root -"
+      ) cfg.configs;
+
       assertions = lib.concatMap (
         name:
         let
