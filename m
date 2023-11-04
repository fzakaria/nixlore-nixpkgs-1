From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/sway: reimplement enableRealtime and disable it by default
Date: Sat, 04 Nov 2023 12:21:45 +0000
Message-ID: <265448.patch.07009f0fc616@nixpkgs.nixlore.dev>
In-Reply-To: <265448@nixpkgs.nixlore.dev>
References: <265448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265448/commits/07009f0fc616ac47f94d7b2cc4d475d8b1030902
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alternative for https://github.com/NixOS/nixpkgs/pull/265358.

This will reimplement this option using `security.pam.loginLimits`
instead of `security.wrappers`. Has the advantage that it doesn't break
any programs, doesn't need an extra patch and also work in Home-Manager.

However this also has the caveat that will allow any program from users
in `@users` group to have real-time privilegies. This is why this option
is disabled by default now.
---
 nixos/modules/programs/wayland/sway.nix       | 19 ++++++++++---------
 nixos/tests/sway.nix                          |  5 ++++-
 .../window-managers/sway/default.nix          |  2 --
 3 files changed, 14 insertions(+), 12 deletions(-)

diff --git a/nixos/modules/programs/wayland/sway.nix b/nixos/modules/programs/wayland/sway.nix
index de739faabee9..2866b62688e7 100644
--- a/nixos/modules/programs/wayland/sway.nix
+++ b/nixos/modules/programs/wayland/sway.nix
@@ -45,7 +45,9 @@ in {
     enableRealtime = mkEnableOption (lib.mdDoc ''
       add CAP_SYS_NICE capability on `sway` binary for realtime scheduling
       privileges. This may improve latency and reduce stuttering, specially in
-      high load scenarios'') // { default = true; };
+      high load scenarios.
+      Enabling this option will allow any program run by the "users" group to
+      request real-time priority'');
 
     package = mkOption {
       type = with types; nullOr package;
@@ -154,14 +156,13 @@ in {
             "sway/config".source = mkOptionDefault "${cfg.package}/etc/sway/config";
           };
         };
-        security.wrappers = mkIf (cfg.enableRealtime && cfg.package != null) {
-          sway = {
-            owner = "root";
-            group = "root";
-            source = "${cfg.package}/bin/sway";
-            capabilities = "cap_sys_nice+ep";
-          };
-        };
+
+        # Enabled without checking for `(cfg.package != null)` here because
+        # this also works in Home-Manager.
+        security.pam.loginLimits = mkIf (cfg.enableRealtime) [
+          { domain = "@users"; item = "rtprio"; type = "-"; value = 1; }
+        ];
+
         # To make a Sway session available if a display manager like SDDM is enabled:
         services.xserver.displayManager.sessionPackages = optionals (cfg.package != null) [ cfg.package ]; }
       (import ./wayland-session.nix { inherit lib pkgs; })
diff --git a/nixos/tests/sway.nix b/nixos/tests/sway.nix
index 695d4a770810..7874b47f8639 100644
--- a/nixos/tests/sway.nix
+++ b/nixos/tests/sway.nix
@@ -66,7 +66,10 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
       fi
     '';
 
-    programs.sway.enable = true;
+    programs.sway = {
+      enable = true;
+      enableRealtime = true;
+    };
 
     # To test pinentry via gpg-agent:
     programs.gnupg.agent.enable = true;
diff --git a/pkgs/applications/window-managers/sway/default.nix b/pkgs/applications/window-managers/sway/default.nix
index a830a6a5752d..6e11d842fe92 100644
--- a/pkgs/applications/window-managers/sway/default.nix
+++ b/pkgs/applications/window-managers/sway/default.nix
@@ -44,8 +44,6 @@ stdenv.mkDerivation (finalAttrs: {
     # Use /run/current-system/sw/share and /etc instead of /nix/store
     # references:
     ./sway-config-nixos-paths.patch
-    # Drop ambient capabilities after getting SCHED_RR
-    ./drop_ambient_capabilities.patch
   ];
 
   strictDeps = true;
