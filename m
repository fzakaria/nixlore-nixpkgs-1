From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/64] nixos/akkoma: tmpfiles.rules -> tmpfiles.settings
Date: Sun, 22 Sep 2024 20:19:25 +0000
Message-ID: <343796.patch.48c94501f60d@nixpkgs.nixlore.dev>
In-Reply-To: <343796@nixpkgs.nixlore.dev>
References: <343796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343796/commits/48c94501f60d0cf36ae75561d567abe7da9f9942
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/akkoma.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/web-apps/akkoma.nix b/nixos/modules/services/web-apps/akkoma.nix
index 17c221778d89..42e817912c6d 100644
--- a/nixos/modules/services/web-apps/akkoma.nix
+++ b/nixos/modules/services/web-apps/akkoma.nix
@@ -1112,10 +1112,16 @@ in {
       };
     };
 
-    systemd.tmpfiles.rules = [
-      "d ${uploadDir}  0700 ${cfg.user} ${cfg.group} - -"
-      "Z ${uploadDir} ~0700 ${cfg.user} ${cfg.group} - -"
-    ];
+    systemd.tmpfiles.settings."10-akkoma".${uploadDir} = {
+      d = {
+        inherit (cfg) user group;
+        mode = "0700";
+      };
+      Z = {
+        inherit (cfg) user group;
+        mode = "~0700";
+      };
+    };
 
     environment.systemPackages = mkIf (cfg.installWrapper) [ userWrapper ];
 
