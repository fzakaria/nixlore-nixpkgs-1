From: "Ryan Hendrickson" <ryan.hendrickson@alum.mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/mjolnir: add services.mjolnir.package option
Date: Sun, 10 Mar 2024 05:29:29 +0000
Message-ID: <294653.patch.f4c8ffa38bda@nixpkgs.nixlore.dev>
In-Reply-To: <294653@nixpkgs.nixlore.dev>
References: <294653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294653/commits/f4c8ffa38bdaaa90c1e6a065d3bb930bae86c615
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2405.section.md |  2 ++
 nixos/modules/services/matrix/mjolnir.nix         | 13 +++++++++++--
 2 files changed, 13 insertions(+), 2 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
index 72389518b1ea..57657f15ac60 100644
--- a/nixos/doc/manual/release-notes/rl-2405.section.md
+++ b/nixos/doc/manual/release-notes/rl-2405.section.md
@@ -320,6 +320,8 @@ The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been m
 - The Matrix homeserver [Synapse](https://element-hq.github.io/synapse/) module now supports configuring UNIX domain socket [listeners](#opt-services.matrix-synapse.settings.listeners) through the `path` option.
   The default replication worker on the main instance has been migrated away from TCP sockets to UNIX domain sockets.
 
+- A `services.mjolnir.package` option has been added.
+
 - Programs written in [Nim](https://nim-lang.org/) are built with libraries selected by lockfiles.
   The `nimPackages` and `nim2Packages` sets have been removed.
   See https://nixos.org/manual/nixpkgs/unstable#nim for more information.
diff --git a/nixos/modules/services/matrix/mjolnir.nix b/nixos/modules/services/matrix/mjolnir.nix
index 4e9a915c23c7..d477a0630dd9 100644
--- a/nixos/modules/services/matrix/mjolnir.nix
+++ b/nixos/modules/services/matrix/mjolnir.nix
@@ -4,6 +4,8 @@ with lib;
 let
   cfg = config.services.mjolnir;
 
+  mjolnir = cfg.package;
+
   yamlConfig = {
     inherit (cfg) dataPath managementRoom protectedRooms;
 
@@ -30,7 +32,7 @@ let
 
   # these config files will be merged one after the other to build the final config
   configFiles = [
-    "${pkgs.mjolnir}/libexec/mjolnir/deps/mjolnir/config/default.yaml"
+    "${mjolnir}/libexec/mjolnir/deps/mjolnir/config/default.yaml"
     moduleConfigFile
   ];
 
@@ -67,6 +69,13 @@ in
   options.services.mjolnir = {
     enable = mkEnableOption (lib.mdDoc "Mjolnir, a moderation tool for Matrix");
 
+    package = mkOption {
+      type = types.package;
+      default = pkgs.mjolnir;
+      defaultText = literalExpression "pkgs.mjolnir";
+      description = lib.mdDoc "Mjolnir package to use.";
+    };
+
     homeserverUrl = mkOption {
       type = types.str;
       default = "https://matrix.org";
@@ -200,7 +209,7 @@ in
       wantedBy = [ "multi-user.target" ];
 
       serviceConfig = {
-        ExecStart = ''${pkgs.mjolnir}/bin/mjolnir --mjolnir-config ./config/default.yaml'';
+        ExecStart = ''${mjolnir}/bin/mjolnir --mjolnir-config ./config/default.yaml'';
         ExecStartPre = [ generateConfig ];
         WorkingDirectory = cfg.dataPath;
         StateDirectory = "mjolnir";
