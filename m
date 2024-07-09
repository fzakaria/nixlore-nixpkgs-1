From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/magic-wormhole-mailbox-server: nixfmt
Date: Tue, 09 Jul 2024 22:25:36 +0000
Message-ID: <325951.patch.12de9a746997@nixpkgs.nixlore.dev>
In-Reply-To: <325951@nixpkgs.nixlore.dev>
References: <325951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325951/commits/12de9a746997db5ad5a9cc1b823bbb400e4e6012
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/magic-wormhole-mailbox-server.nix    | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/networking/magic-wormhole-mailbox-server.nix b/nixos/modules/services/networking/magic-wormhole-mailbox-server.nix
index 03210bca371c..2edd81045dde 100644
--- a/nixos/modules/services/networking/magic-wormhole-mailbox-server.nix
+++ b/nixos/modules/services/networking/magic-wormhole-mailbox-server.nix
@@ -1,11 +1,19 @@
-{ config, lib, pkgs, ... }:
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
 
 with lib;
 
 let
   cfg = config.services.magic-wormhole-mailbox-server;
   dataDir = "/var/lib/magic-wormhole-mailbox-server;";
-  python = pkgs.python3.withPackages (py: [ py.magic-wormhole-mailbox-server py.twisted ]);
+  python = pkgs.python3.withPackages (py: [
+    py.magic-wormhole-mailbox-server
+    py.twisted
+  ]);
 in
 {
   options.services.magic-wormhole-mailbox-server = {
@@ -23,6 +31,5 @@ in
         StateDirectory = baseNameOf dataDir;
       };
     };
-
   };
 }
