From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/64] nixos/vdr: tmpfiles.rules -> tmpfiles.settings
Date: Sun, 22 Sep 2024 20:19:38 +0000
Message-ID: <343796.patch.619801518033@nixpkgs.nixlore.dev>
In-Reply-To: <343796@nixpkgs.nixlore.dev>
References: <343796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343796/commits/619801518033e94b6de8697556e81a821e561a38
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/vdr.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/hardware/vdr.nix b/nixos/modules/services/hardware/vdr.nix
index 6adab680257f..ff10e7225236 100644
--- a/nixos/modules/services/hardware/vdr.nix
+++ b/nixos/modules/services/hardware/vdr.nix
@@ -50,10 +50,15 @@ in
 
   config = mkIf cfg.enable {
 
-    systemd.tmpfiles.rules = [
-      "d ${cfg.videoDir} 0755 ${cfg.user} ${cfg.group} -"
-      "Z ${cfg.videoDir} - ${cfg.user} ${cfg.group} -"
-    ];
+    systemd.tmpfiles.settings."10-vdr".${cfg.videoDir} = {
+      d = {
+        inherit (cfg) user group;
+        mode = "0755";
+      };
+      Z = {
+        inherit (cfg) user group;
+      };
+    };
 
     systemd.services.vdr = {
       description = "VDR";
