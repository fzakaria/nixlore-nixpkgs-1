From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/terraria: Support running TShock instead
Date: Thu, 08 May 2025 18:47:03 +0000
Message-ID: <405322.patch.d756f033af65@nixpkgs.nixlore.dev>
In-Reply-To: <405322@nixpkgs.nixlore.dev>
References: <405322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405322/commits/d756f033af657088f9c33a9430b5bb17fd39bde9
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/games/terraria.nix | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/games/terraria.nix b/nixos/modules/services/games/terraria.nix
index 60aa06f01b2d..f5aed8477e87 100644
--- a/nixos/modules/services/games/terraria.nix
+++ b/nixos/modules/services/games/terraria.nix
@@ -64,6 +64,16 @@ in
         '';
       };
 
+      package = lib.mkOption {
+        type = lib.types.package;
+        default = pkgs.terraria-server;
+        defaultText = lib.literalExpression "pkgs.terraria-server";
+        example = lib.literalExpression "pkgs.tshock";
+        description = ''
+          Specifies the package that should be run as a Terraria server.
+        '';
+      };
+
       port = lib.mkOption {
         type = lib.types.port;
         default = 7777;
@@ -178,7 +188,9 @@ in
         Type = "forking";
         GuessMainPID = true;
         UMask = 7;
-        ExecStart = "${tmuxCmd} new -d ${pkgs.terraria-server}/bin/TerrariaServer ${lib.concatStringsSep " " flags}";
+        # TShock writes ServerLog.txt to $PWD
+        WorkingDirectory = cfg.dataDir;
+        ExecStart = "${tmuxCmd} new -d ${lib.getExe cfg.package} ${lib.concatStringsSep " " flags}";
         ExecStop = "${stopScript} $MAINPID";
       };
     };
