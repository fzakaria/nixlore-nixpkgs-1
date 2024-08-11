From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 058/100] nixos/tinysparql: Format with nixfmt
Date: Sun, 11 Aug 2024 13:55:40 +0000
Message-ID: <333911.patch.f65d30431600@nixpkgs.nixlore.dev>
In-Reply-To: <333911@nixpkgs.nixlore.dev>
References: <333911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333911/commits/f65d30431600eaf0d7a6f0bd9f93e3301e22d763
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As requested by CI.
---
 .../services/desktops/gnome/tinysparql.nix    | 41 +++++++++++++++----
 1 file changed, 33 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/desktops/gnome/tinysparql.nix b/nixos/modules/services/desktops/gnome/tinysparql.nix
index 6e751e23040f..13c19479f75e 100644
--- a/nixos/modules/services/desktops/gnome/tinysparql.nix
+++ b/nixos/modules/services/desktops/gnome/tinysparql.nix
@@ -1,6 +1,11 @@
 # TinySPARQL daemon.
 
-{ config, pkgs, lib, ... }:
+{
+  config,
+  pkgs,
+  lib,
+  ...
+}:
 
 let
   cfg = config.services.gnome.tinysparql;
@@ -12,12 +17,33 @@ in
   };
 
   imports = [
-    (lib.mkRemovedOptionModule [ "services" "gnome" "tracker" "subcommandPackages" ] ''
-      This option is broken since 3.7 and since 3.8 tracker (tinysparql) no longer expect
-      CLI to be extended by external projects, note that tracker-miners (localsearch) now
-      provides its own CLI tool.
-    '')
-    (lib.mkRenamedOptionModule [ "services" "gnome" "tracker" "enable" ] [ "services" "gnome" "tinysparql" "enable" ])
+    (lib.mkRemovedOptionModule
+      [
+        "services"
+        "gnome"
+        "tracker"
+        "subcommandPackages"
+      ]
+      ''
+        This option is broken since 3.7 and since 3.8 tracker (tinysparql) no longer expect
+        CLI to be extended by external projects, note that tracker-miners (localsearch) now
+        provides its own CLI tool.
+      ''
+    )
+    (lib.mkRenamedOptionModule
+      [
+        "services"
+        "gnome"
+        "tracker"
+        "enable"
+      ]
+      [
+        "services"
+        "gnome"
+        "tinysparql"
+        "enable"
+      ]
+    )
   ];
 
   ###### interface
@@ -39,7 +65,6 @@ in
 
   };
 
-
   ###### implementation
 
   config = lib.mkIf cfg.enable {
