From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/waybar: fix programs not found error in scripts
Date: Wed, 02 Oct 2024 04:38:34 +0000
Message-ID: <345841.patch.3447af5ddee1@nixpkgs.nixlore.dev>
In-Reply-To: <345841@nixpkgs.nixlore.dev>
References: <345841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345841/commits/3447af5ddee14643b3fc54a66b14d2ecfa8e1e4d
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit forcefully changes the Environment/PATH of the service unit and points it to commonly used ones like user packages and environment packages.

Starting Waybar using Systemd is convenient but it also brings up the problem of executables not being found, as their PATH is not imported to the systemd service's environment.
This broke custom scripts used for Waybar modules, as they were not able to find the executables they were calling.

Ex:
```log
Oct 01 20:52:01 Ainz-NIX waybar[609010]: /usr/bin/env: ‘bash’: No such file or directory
Oct 01 20:52:02 Ainz-NIX waybar[609012]: /usr/bin/env: ‘bash’: No such file or directory
Oct 01 20:55:59 Ainz-NIX waybar[658271]: /usr/bin/env: ‘bash’: No such file or directory
Oct 01 20:55:59 Ainz-NIX waybar[5299]: sh: line 1: pavucontrol: command not found
```

Signed-off-by: John Titor <50095635+JohnRTitor@users.noreply.github.com>
---
 nixos/modules/programs/wayland/waybar.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/nixos/modules/programs/wayland/waybar.nix b/nixos/modules/programs/wayland/waybar.nix
index 074537ea9ed3..375f0ac6cbda 100644
--- a/nixos/modules/programs/wayland/waybar.nix
+++ b/nixos/modules/programs/wayland/waybar.nix
@@ -23,6 +23,13 @@ in
     systemd = {
       packages = [ cfg.package ];
       user.services.waybar.wantedBy = [ "graphical-session.target" ];
+
+      # If Waybar modules/configurations are using executables/commands without their explicit PATHs
+      # they might not work as we are using a systemd service to start Waybar
+      # Here we are manually importing PATH variable to the service environment fixing the issue
+      user.services.waybar.environment.PATH =
+        lib.mkOverride 90
+          "/run/wrappers/bin:/etc/profiles/per-user/%u/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin";
     };
   };
 
