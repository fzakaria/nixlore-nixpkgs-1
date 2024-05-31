From: "Dawid Dziurla" <dawidd0811@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/systemd: simplify hooks function
Date: Fri, 31 May 2024 14:17:16 +0000
Message-ID: <316168.patch.fbbc41f7daea@nixpkgs.nixlore.dev>
In-Reply-To: <316168@nixpkgs.nixlore.dev>
References: <316168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316168/commits/fbbc41f7daeab95dbec8df18e83c4fa41b69f51f
X-GitHub-Login: dawidd6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/systemd.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index f93f3f83594f..14a4ab596b52 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -503,8 +503,8 @@ in
     environment.systemPackages = [ cfg.package ];
 
     environment.etc = let
-      # generate contents for /etc/systemd/${scope}-${type} from attrset of links and packages
-      hooks = scope: type: links: pkgs.runCommand "${scope}-${type}" {
+      # generate contents for /etc/systemd/${dir} from attrset of links and packages
+      hooks = dir: links: pkgs.runCommand "${dir}" {
           preferLocalBuild = true;
           packages = cfg.packages;
       } ''
@@ -512,7 +512,7 @@ in
         mkdir -p $out
         for package in $packages
         do
-          for hook in $package/lib/systemd/${scope}-${type}/*
+          for hook in $package/lib/systemd/${dir}/*
           do
             ln -s $hook $out/
           done
@@ -562,9 +562,9 @@ in
         ${cfg.sleep.extraConfig}
       '';
 
-      "systemd/user-generators" = { source = hooks "user" "generators" cfg.user.generators; };
-      "systemd/system-generators" = { source = hooks "system" "generators" cfg.generators; };
-      "systemd/system-shutdown" = { source = hooks "system" "shutdown" cfg.shutdown; };
+      "systemd/user-generators" = { source = hooks "user-generators" cfg.user.generators; };
+      "systemd/system-generators" = { source = hooks "system-generators" cfg.generators; };
+      "systemd/system-shutdown" = { source = hooks "system-shutdown" cfg.shutdown; };
     });
 
     services.dbus.enable = true;
