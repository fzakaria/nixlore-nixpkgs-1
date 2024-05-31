From: "Dawid Dziurla" <dawidd0811@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/systemd: link user-generators
Date: Fri, 31 May 2024 14:17:14 +0000
Message-ID: <316168.patch.25ad0cdbfcd2@nixpkgs.nixlore.dev>
In-Reply-To: <316168@nixpkgs.nixlore.dev>
References: <316168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316168/commits/25ad0cdbfcd2e3d0c62a77cf78a2c2067ac7831b
X-GitHub-Login: dawidd6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/systemd.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index c82924763d5e..f93f3f83594f 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -503,8 +503,8 @@ in
     environment.systemPackages = [ cfg.package ];
 
     environment.etc = let
-      # generate contents for /etc/systemd/system-${type} from attrset of links and packages
-      hooks = type: links: pkgs.runCommand "system-${type}" {
+      # generate contents for /etc/systemd/${scope}-${type} from attrset of links and packages
+      hooks = scope: type: links: pkgs.runCommand "${scope}-${type}" {
           preferLocalBuild = true;
           packages = cfg.packages;
       } ''
@@ -512,7 +512,7 @@ in
         mkdir -p $out
         for package in $packages
         do
-          for hook in $package/lib/systemd/system-${type}/*
+          for hook in $package/lib/systemd/${scope}-${type}/*
           do
             ln -s $hook $out/
           done
@@ -562,8 +562,9 @@ in
         ${cfg.sleep.extraConfig}
       '';
 
-      "systemd/system-generators" = { source = hooks "generators" cfg.generators; };
-      "systemd/system-shutdown" = { source = hooks "shutdown" cfg.shutdown; };
+      "systemd/user-generators" = { source = hooks "user" "generators" cfg.user.generators; };
+      "systemd/system-generators" = { source = hooks "system" "generators" cfg.generators; };
+      "systemd/system-shutdown" = { source = hooks "system" "shutdown" cfg.shutdown; };
     });
 
     services.dbus.enable = true;
