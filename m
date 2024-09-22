From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/64] nixos/nncp: tmpfiles.rules -> tmpfiles.settings
Date: Sun, 22 Sep 2024 20:19:54 +0000
Message-ID: <343796.patch.bd209e96423b@nixpkgs.nixlore.dev>
In-Reply-To: <343796@nixpkgs.nixlore.dev>
References: <343796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343796/commits/bd209e96423bdff2a8e8a95a689c30b749f68d5c
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/nncp.nix | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/programs/nncp.nix b/nixos/modules/programs/nncp.nix
index 3feccef4cf11..5301d3e41121 100644
--- a/nixos/modules/programs/nncp.nix
+++ b/nixos/modules/programs/nncp.nix
@@ -63,10 +63,18 @@ in {
       log = lib.mkDefault "/var/spool/nncp/log";
     };
 
-    systemd.tmpfiles.rules = [
-      "d ${programCfg.settings.spool} 0770 root ${programCfg.group}"
-      "f ${programCfg.settings.log} 0770 root ${programCfg.group}"
-    ];
+    systemd.tmpfiles.settings."10-nncp" = {
+      ${programCfg.settings.spool}.d = {
+        user = "root";
+        inherit (programCfg) group;
+        mode = "0770";
+      };
+      ${programCfg.settings.log}.f = {
+        user = "root";
+        inherit (programCfg) group;
+        mode = "0770";
+      };
+    };
 
     systemd.services.nncp-config = {
       path = [ pkg ];
