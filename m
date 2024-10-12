From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/swraid: enable it by default
Date: Sat, 12 Oct 2024 19:25:41 +0000
Message-ID: <348134.patch.cbce36b79257@nixpkgs.nixlore.dev>
In-Reply-To: <348134@nixpkgs.nixlore.dev>
References: <348134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348134/commits/cbce36b792572cf6bfb04ddf1eb118dcac98fbd9
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it is detected automatically now according to https://github.com/NixOS/nixpkgs/pull/343760#issuecomment-2366875162, so enable it by default
---
 nixos/doc/manual/release-notes/rl-2411.section.md | 3 +++
 nixos/modules/tasks/swraid.nix                    | 7 ++-----
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
index b2930f3b6f29..67818e251b94 100644
--- a/nixos/doc/manual/release-notes/rl-2411.section.md
+++ b/nixos/doc/manual/release-notes/rl-2411.section.md
@@ -268,6 +268,9 @@
   Processes also now run as a dynamically allocated user by default instead of
   root.
 
+- Software raid is enabled by default now, and is controlled by `boot.swraid.enable`.
+  This was previously disabled in 23.11.
+
 - The `mautrix-signal` module was adapted to incorporate the configuration rearrangement that resulted from the update to the mautrix bridgev2 architecture. Pre-0.7.0 configurations should continue to work.
   In case you want to update your configuration make sure to check the NixOS manual.
 
diff --git a/nixos/modules/tasks/swraid.nix b/nixos/modules/tasks/swraid.nix
index ad9b1ab0fa1a..04573747d36f 100644
--- a/nixos/modules/tasks/swraid.nix
+++ b/nixos/modules/tasks/swraid.nix
@@ -4,8 +4,6 @@
 
   mdadm_conf = config.environment.etc."mdadm.conf";
 
-  enable_implicitly_for_old_state_versions = lib.versionOlder config.system.stateVersion "23.11";
-
   minimum_config_is_set = config_text:
     (builtins.match ".*(MAILADDR|PROGRAM).*" mdadm_conf.text) != null;
 
@@ -31,7 +29,7 @@ in {
         should detect it correctly in the standard installation
         procedure.
       '';
-      default = enable_implicitly_for_old_state_versions;
+      default = true;
       defaultText = "`true` if stateVersion is older than 23.11";
     };
 
@@ -43,8 +41,7 @@ in {
   };
 
   config = lib.mkIf cfg.enable {
-    warnings = lib.mkIf
-        ( !enable_implicitly_for_old_state_versions && !minimum_config_is_set mdadm_conf)
+    warnings = lib.mkIf (!minimum_config_is_set mdadm_conf)
         [ "mdadm: Neither MAILADDR nor PROGRAM has been set. This will cause the `mdmon` service to crash." ];
 
     environment.systemPackages = [ pkgs.mdadm ];
