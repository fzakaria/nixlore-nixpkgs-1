From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/gerrit: Allow specifying the state directory
Date: Wed, 16 Oct 2024 12:25:04 +0000
Message-ID: <349017.patch.ae0f2bcdfdd1@nixpkgs.nixlore.dev>
In-Reply-To: <349017@nixpkgs.nixlore.dev>
References: <349017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349017/commits/ae0f2bcdfdd15f864956a088b789e0d17ab152ac
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 nixos/modules/services/web-apps/gerrit.nix | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/web-apps/gerrit.nix b/nixos/modules/services/web-apps/gerrit.nix
index fe14b4e7854e..7cbc3db6473a 100644
--- a/nixos/modules/services/web-apps/gerrit.nix
+++ b/nixos/modules/services/web-apps/gerrit.nix
@@ -145,6 +145,14 @@ in
           TODO
         '';
       };
+
+      stateDir = mkOption {
+        type = types.path;
+        default = "/var/lib/gerrit";
+        description = ''
+          TODO
+        '';
+      };
     };
   };
 
@@ -192,10 +200,10 @@ in
       ];
 
       environment = {
-        GERRIT_HOME = "%S/gerrit";
+        GERRIT_HOME = "${cfg.stateDir}";
         GERRIT_TMP = "%T";
-        HOME = "%S/gerrit";
-        XDG_CONFIG_HOME = "%S/gerrit/.config";
+        HOME = "${cfg.stateDir}";
+        XDG_CONFIG_HOME = "${cfg.stateDir}/.config";
       };
 
       preStart = ''
@@ -229,9 +237,9 @@ in
         LimitNOFILE = 4096;
         StandardInput = "socket";
         StandardOutput = "journal";
-        StateDirectory = "gerrit";
+        StateDirectory = mkIf (cfg.stateDir == "/var/lib/gerrit") "gerrit";
         StateDirectoryMode = 750;
-        WorkingDirectory = "%S/gerrit";
+        WorkingDirectory = "${cfg.stateDir}";
         AmbientCapabilities = "";
         CapabilityBoundingSet = "";
         LockPersonality = true;
