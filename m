From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/64] nixos/heartbeat: tmpfiles.rules -> tmpfiles.settings
Date: Sun, 22 Sep 2024 20:19:40 +0000
Message-ID: <343796.patch.6e712c2e6ea5@nixpkgs.nixlore.dev>
In-Reply-To: <343796@nixpkgs.nixlore.dev>
References: <343796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343796/commits/6e712c2e6ea5427d1b5429a1754f02f3cd4df983
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/logging/heartbeat.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/logging/heartbeat.nix b/nixos/modules/services/logging/heartbeat.nix
index a9fa644d550d..9b3710bca356 100644
--- a/nixos/modules/services/logging/heartbeat.nix
+++ b/nixos/modules/services/logging/heartbeat.nix
@@ -55,9 +55,10 @@ in
 
   config = lib.mkIf cfg.enable {
 
-    systemd.tmpfiles.rules = [
-      "d '${cfg.stateDir}' - nobody nogroup - -"
-    ];
+    systemd.tmpfiles.settings."10-heartbeat".${cfg.stateDir}.d = {
+      user = "nobody";
+      group = "nogroup";
+    };
 
     systemd.services.heartbeat = with pkgs; {
       description = "heartbeat log shipper";
