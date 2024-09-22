From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 62/64] nixos/firebird: tmpfiles.rules -> tmpfiles.settings
Date: Sun, 22 Sep 2024 20:20:19 +0000
Message-ID: <343796.patch.ac5ec879c2dd@nixpkgs.nixlore.dev>
In-Reply-To: <343796@nixpkgs.nixlore.dev>
References: <343796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343796/commits/ac5ec879c2dd4e508cfc856fe4769cf25c8ee2a9
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/firebird.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/databases/firebird.nix b/nixos/modules/services/databases/firebird.nix
index 4b2b34ae7b1d..5967f4328246 100644
--- a/nixos/modules/services/databases/firebird.nix
+++ b/nixos/modules/services/databases/firebird.nix
@@ -82,10 +82,16 @@ in
 
     environment.systemPackages = [cfg.package];
 
-    systemd.tmpfiles.rules = [
-      "d '${dataDir}' 0700 ${cfg.user} - - -"
-      "d '${systemDir}' 0700 ${cfg.user} - - -"
-    ];
+    systemd.tmpfiles.settings."10-firebird" = {
+      ${dataDir}.d = {
+        inherit (cfg) user;
+        mode = "0700";
+      };
+      ${systemDir}.d = {
+        inherit (cfg) user;
+        mode = "0700";
+      };
+    };
 
     systemd.services.firebird =
       { description = "Firebird Super-Server";
