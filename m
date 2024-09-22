From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/64] nixos/trilium: tmpfiles.rules -> tmpfiles.settings
Date: Sun, 22 Sep 2024 20:19:48 +0000
Message-ID: <343796.patch.b7a24038cd59@nixpkgs.nixlore.dev>
In-Reply-To: <343796@nixpkgs.nixlore.dev>
References: <343796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343796/commits/b7a24038cd59b59c0b96422a84984a855793bd15
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/trilium.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/web-apps/trilium.nix b/nixos/modules/services/web-apps/trilium.nix
index 42b0a16827c3..14cc5e4e9756 100644
--- a/nixos/modules/services/web-apps/trilium.nix
+++ b/nixos/modules/services/web-apps/trilium.nix
@@ -124,10 +124,14 @@ in
       };
     };
 
-    systemd.tmpfiles.rules = [
-      "d  ${cfg.dataDir}            0750 trilium trilium - -"
-      "L+ ${cfg.dataDir}/config.ini -    -       -       - ${configIni}"
-    ];
+    systemd.tmpfiles.settings."10-trilium" = {
+      "${cfg.dataDir}".d = {
+        user = "trilium";
+        group = "trilium";
+        mode = "0750";
+      };
+      "${cfg.dataDir}/config.ini"."L+".argument = configIni;
+    };
 
   }
 
