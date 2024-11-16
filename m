From: =?utf-8?q?Sebasti=C3=A1n_Zavala_Villag=C3=B3mez?= <sebaszv@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/hypridle: make systemd user service only run under Hyprland
Date: Sat, 16 Nov 2024 08:47:18 +0000
Message-ID: <356404.patch.665cda441d6e@nixpkgs.nixlore.dev>
In-Reply-To: <356404@nixpkgs.nixlore.dev>
References: <356404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356404/commits/665cda441d6e6452742c71c84f53b9863ba56c5c
X-GitHub-Login: sebaszv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2411.section.md |  2 ++
 nixos/modules/services/wayland/hypridle.nix       | 15 +++++++++------
 2 files changed, 11 insertions(+), 6 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
index d36173177251..5c7e7ef1be56 100644
--- a/nixos/doc/manual/release-notes/rl-2411.section.md
+++ b/nixos/doc/manual/release-notes/rl-2411.section.md
@@ -870,6 +870,8 @@
 - `services.localtimed.enable = true` will now set `time.timeZone = null`.
   This is to avoid silently shadowing a user's explicitly defined timezone without recognition on the user's part.
 
+- `services.hypridle` will only start if `XDG_CURRENT_DESKTOP=Hyprland` is detected.
+
 - `qgis` and `qgis-ltr` are now built without `grass` by default. `grass` support can be enabled with `qgis.override { withGrass = true; }`.
 
 - `virtualisation.incus` module gained new `incus-user.service` and `incus-user.socket` systemd units. It is now possible to add a user to `incus` group instead of `incus-admin` for increased security.
diff --git a/nixos/modules/services/wayland/hypridle.nix b/nixos/modules/services/wayland/hypridle.nix
index 83a081aa6741..60838e4a8d41 100644
--- a/nixos/modules/services/wayland/hypridle.nix
+++ b/nixos/modules/services/wayland/hypridle.nix
@@ -19,12 +19,15 @@ in
 
     systemd = {
       packages = [ cfg.package ];
-      user.services.hypridle.wantedBy = [ "graphical-session.target" ];
-      user.services.hypridle.path = [
-        config.programs.hyprland.package
-        config.programs.hyprlock.package
-        pkgs.procps
-      ];
+      user.services.hypridle = {
+        wantedBy = [ "graphical-session.target" ];
+        path = [
+          config.programs.hyprland.package
+          config.programs.hyprlock.package
+          pkgs.procps
+        ];
+        unitConfig.ConditionEnvironment = "XDG_CURRENT_DESKTOP=Hyprland";
+      };
     };
   };
 
