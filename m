From: "Florian Engel" <engelflorian@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/adguardhome: Enable strict shell checks in test
Date: Thu, 12 Dec 2024 17:13:25 +0000
Message-ID: <364657.patch.6c85c6eb0050@nixpkgs.nixlore.dev>
In-Reply-To: <364657@nixpkgs.nixlore.dev>
References: <364657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364657/commits/6c85c6eb00509421190f5aa705769dcb98266815
X-GitHub-Login: StillerHarpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/users-groups.nix               |  2 +-
 nixos/modules/programs/bash/bash.nix                | 10 +++++-----
 nixos/modules/services/networking/adguardhome.nix   |  3 ++-
 nixos/modules/tasks/network-interfaces-scripted.nix |  8 ++++----
 nixos/modules/testing/test-instrumentation.nix      |  3 ++-
 nixos/tests/adguardhome.nix                         |  4 ++++
 6 files changed, 18 insertions(+), 12 deletions(-)

diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
index 845f9fdaf68e..6b9249e9fb70 100644
--- a/nixos/modules/config/users-groups.nix
+++ b/nixos/modules/config/users-groups.nix
@@ -800,7 +800,7 @@ in {
 
     environment.profiles = [
       "$HOME/.nix-profile"
-      "\${XDG_STATE_HOME}/nix/profile"
+      "\${XDG_STATE_HOME-}/nix/profile"
       "$HOME/.local/state/nix/profile"
       "/etc/profiles/per-user/$USER"
     ];
diff --git a/nixos/modules/programs/bash/bash.nix b/nixos/modules/programs/bash/bash.nix
index 213f0d2698ae..d6c9fdbbbf17 100644
--- a/nixos/modules/programs/bash/bash.nix
+++ b/nixos/modules/programs/bash/bash.nix
@@ -123,7 +123,7 @@ in
         shellAliases = builtins.mapAttrs (name: lib.mkDefault) cfge.shellAliases;
 
         shellInit = ''
-          if [ -z "$__NIXOS_SET_ENVIRONMENT_DONE" ]; then
+          if [ -z "''${__NIXOS_SET_ENVIRONMENT_DONE+x}" ]; then
               . ${config.system.build.setEnvironment}
           fi
 
@@ -153,7 +153,7 @@ in
         # This file is read for login shells.
 
         # Only execute this file once per shell.
-        if [ -n "$__ETC_PROFILE_SOURCED" ]; then return; fi
+        if [ -n "''${__ETC_PROFILE_SOURCED+x}" ]; then return; fi
         __ETC_PROFILE_SOURCED=1
 
         # Prevent this file from being sourced by interactive non-login child shells.
@@ -176,18 +176,18 @@ in
         # /etc/bashrc: DO NOT EDIT -- this file has been generated automatically.
 
         # Only execute this file once per shell.
-        if [ -n "$__ETC_BASHRC_SOURCED" ] || [ -n "$NOSYSBASHRC" ]; then return; fi
+        if [ -n "''${__ETC_BASHRC_SOURCED+x}" ] || [ -n "''${NOSYSBASHRC+x}" ]; then return; fi
         __ETC_BASHRC_SOURCED=1
 
         # If the profile was not loaded in a parent process, source
         # it.  But otherwise don't do it because we don't want to
         # clobber overridden values of $PATH, etc.
-        if [ -z "$__ETC_PROFILE_DONE" ]; then
+        if [ -z "''${__ETC_PROFILE_DONE+x}" ]; then
             . /etc/profile
         fi
 
         # We are not always an interactive shell.
-        if [ -n "$PS1" ]; then
+        if [ -n "''${PS1+x}" ]; then
             ${cfg.interactiveShellInit}
         fi
 
diff --git a/nixos/modules/services/networking/adguardhome.nix b/nixos/modules/services/networking/adguardhome.nix
index fc23d2af0b22..e37189a9ae0e 100644
--- a/nixos/modules/services/networking/adguardhome.nix
+++ b/nixos/modules/services/networking/adguardhome.nix
@@ -177,8 +177,9 @@ in
       };
 
       preStart = lib.optionalString (settings != null) ''
+        MUTABLE_SETTINGS=${toString cfg.mutableSettings}
         if    [ -e "$STATE_DIRECTORY/AdGuardHome.yaml" ] \
-           && [ "${toString cfg.mutableSettings}" = "1" ]; then
+           && [ "$MUTABLE_SETTINGS" = "1" ]; then
           # First run a schema_version update on the existing configuration
           # This ensures that both the new config and the existing one have the same schema_version
           # Note: --check-config has the side effect of modifying the file at rest!
diff --git a/nixos/modules/tasks/network-interfaces-scripted.nix b/nixos/modules/tasks/network-interfaces-scripted.nix
index 5043fc0ca670..75074214e646 100644
--- a/nixos/modules/tasks/network-interfaces-scripted.nix
+++ b/nixos/modules/tasks/network-interfaces-scripted.nix
@@ -192,7 +192,7 @@ let
             script =
               ''
                 state="/run/nixos/network/addresses/${i.name}"
-                mkdir -p $(dirname "$state")
+                mkdir -p "$(dirname "$state")"
 
                 ip link set dev "${i.name}" up
 
@@ -206,14 +206,14 @@ let
                     if out=$(ip addr replace "${cidr}" dev "${i.name}" 2>&1); then
                       echo "done"
                     else
-                      echo "'ip addr replace "${cidr}" dev "${i.name}"' failed: $out"
+                      echo "ip addr replace \"${cidr}\" dev \"${i.name}\" failed: $out"
                       exit 1
                     fi
                   ''
                 )}
 
                 state="/run/nixos/network/routes/${i.name}"
-                mkdir -p $(dirname "$state")
+                mkdir -p "$(dirname "$state")"
 
                 ${flip concatMapStrings (i.ipv4.routes ++ i.ipv6.routes) (route:
                   let
@@ -228,7 +228,7 @@ let
                      if out=$(ip route add ${type} "${cidr}" ${options} ${via} dev "${i.name}" proto static 2>&1); then
                        echo "done"
                      elif ! echo "$out" | grep "File exists" >/dev/null 2>&1; then
-                       echo "'ip route add ${type} "${cidr}" ${options} ${via} dev "${i.name}"' failed: $out"
+                       echo "ip route add ${type} \"${cidr}\" ${options} ${via} dev \"${i.name}\" failed: $out"
                        exit 1
                      fi
                   ''
diff --git a/nixos/modules/testing/test-instrumentation.nix b/nixos/modules/testing/test-instrumentation.nix
index 050c817e8718..ba435a201e98 100644
--- a/nixos/modules/testing/test-instrumentation.nix
+++ b/nixos/modules/testing/test-instrumentation.nix
@@ -20,6 +20,7 @@ let
         export DISPLAY=:0.0
 
         if [[ -e /etc/profile ]]; then
+            # shellcheck source=/dev/null
             source /etc/profile
         fi
 
@@ -45,7 +46,7 @@ let
         # we can also run non-NixOS guests during tests. This, however, is
         # mostly futureproofing as the test instrumentation is still very
         # tightly coupled to NixOS.
-        PS1= exec ${pkgs.coreutils}/bin/env bash --norc /dev/hvc0
+        PS1="" exec ${pkgs.coreutils}/bin/env bash --norc /dev/hvc0
       '';
       serviceConfig.KillSignal = "SIGHUP";
   };
diff --git a/nixos/tests/adguardhome.nix b/nixos/tests/adguardhome.nix
index 48bed55e3187..0e1db63fb2cc 100644
--- a/nixos/tests/adguardhome.nix
+++ b/nixos/tests/adguardhome.nix
@@ -1,6 +1,10 @@
 {
   name = "adguardhome";
 
+  defaults = {
+    systemd.enableStrictShellChecks = true;
+  };
+
   nodes = {
     nullConf = {
       services.adguardhome.enable = true;
