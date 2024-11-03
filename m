From: "Alexandre Iooss" <erdnaxe@crans.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/galene: add turnAddress option and fix httpAddress
Date: Sun, 03 Nov 2024 16:17:25 +0000
Message-ID: <353421.patch.0512de251218@nixpkgs.nixlore.dev>
In-Reply-To: <353421@nixpkgs.nixlore.dev>
References: <353421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353421/commits/0512de251218d4ad14a1ad8a73c374ac352d9d4e
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/galene.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/nixos/modules/services/web-apps/galene.nix b/nixos/modules/services/web-apps/galene.nix
index 32854e757ac3..aec180702abc 100644
--- a/nixos/modules/services/web-apps/galene.nix
+++ b/nixos/modules/services/web-apps/galene.nix
@@ -78,6 +78,13 @@ in
         description = "HTTP listen port.";
       };
 
+      turnAddress = mkOption {
+        type = types.str;
+        default = "auto";
+        example = "127.0.0.1:1194";
+        description = "Built-in TURN server listen address and port. Set to \"\" to disable.";
+      };
+
       staticDir = mkOption {
         type = types.str;
         default = "${cfg.package.static}/static";
@@ -145,6 +152,8 @@ in
           WorkingDirectory = cfg.stateDir;
           ExecStart = ''${cfg.package}/bin/galene \
           ${optionalString (cfg.insecure) "-insecure"} \
+          -http ${cfg.httpAddress}:${cfg.httpPort} \
+          -turn ${cfg.turnAddress} \
           -data ${cfg.dataDir} \
           -groups ${cfg.groupsDir} \
           -recordings ${cfg.recordingsDir} \
