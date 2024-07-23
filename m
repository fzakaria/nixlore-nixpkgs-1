From: "Niklas Gollenstede" <gollenstede@ibr.cs.tu-bs.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/system.autoUpgrade: escape "flags".
Date: Tue, 23 Jul 2024 14:31:44 +0000
Message-ID: <329421.patch.4829e43d1ac9@nixpkgs.nixlore.dev>
In-Reply-To: <329421@nixpkgs.nixlore.dev>
References: <329421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329421/commits/4829e43d1ac93d852facb6e2349c1c6d053ab4c2
X-GitHub-Login: NiklasGollenstede
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

system.autoUpgrade.flags is a list of separate CLI arguments. It should be escaped and internally used as such.
---
 nixos/doc/manual/release-notes/rl-2411.section.md | 2 ++
 nixos/modules/tasks/auto-upgrade.nix              | 8 ++++----
 2 files changed, 6 insertions(+), 4 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
index 1c3865b5f834..1a246b545331 100644
--- a/nixos/doc/manual/release-notes/rl-2411.section.md
+++ b/nixos/doc/manual/release-notes/rl-2411.section.md
@@ -234,6 +234,8 @@
 - The `services.mxisd` module has been removed as both [mxisd](https://github.com/kamax-matrix/mxisd) and [ma1sd](https://github.com/ma1uta/ma1sd) are not maintained any longer.
   Consequently the package `pkgs.ma1sd` has also been removed.
 
+- `system.autoUpgrade.flags` is now trated as a list of separate CLI arguments that are individually escaped, instead of being concatenated with spaces.
+
 ## Other Notable Changes {#sec-release-24.11-notable-changes}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
index e0ee31f716aa..fd863502cde1 100644
--- a/nixos/modules/tasks/auto-upgrade.nix
+++ b/nixos/modules/tasks/auto-upgrade.nix
@@ -181,7 +181,7 @@ in {
           "nixpkgs=${cfg.channel}/nixexprs.tar.xz"
         ]
       else
-        [ "--flake ${cfg.flake}" ]);
+        [ "--flake" "${cfg.flake}" ]);
 
     systemd.services.nixos-upgrade = {
       description = "NixOS Upgrade";
@@ -213,7 +213,7 @@ in {
         shutdown = "${config.systemd.package}/bin/shutdown";
         upgradeFlag = optional (cfg.channel == null) "--upgrade";
       in if cfg.allowReboot then ''
-        ${nixos-rebuild} boot ${toString (cfg.flags ++ upgradeFlag)}
+        ${nixos-rebuild} boot ${escapeShellArgs (cfg.flags ++ upgradeFlag)}
         booted="$(${readlink} /run/booted-system/{initrd,kernel,kernel-modules})"
         built="$(${readlink} /nix/var/nix/profiles/system/{initrd,kernel,kernel-modules})"
 
@@ -243,7 +243,7 @@ in {
         ''}
 
         if [ "''${booted}" = "''${built}" ]; then
-          ${nixos-rebuild} ${cfg.operation} ${toString cfg.flags}
+          ${nixos-rebuild} ${cfg.operation} ${escapeShellArgs cfg.flags}
         ${optionalString (cfg.rebootWindow != null) ''
           elif [ "''${do_reboot}" != true ]; then
             echo "Outside of configured reboot window, skipping."
@@ -252,7 +252,7 @@ in {
           ${shutdown} -r +1
         fi
       '' else ''
-        ${nixos-rebuild} ${cfg.operation} ${toString (cfg.flags ++ upgradeFlag)}
+        ${nixos-rebuild} ${cfg.operation} ${escapeShellArgs (cfg.flags ++ upgradeFlag)}
       '';
 
       startAt = cfg.dates;
