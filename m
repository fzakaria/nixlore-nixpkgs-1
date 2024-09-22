From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/64] nixos/nzbhydra2: tmpfiles.rules -> tmpfiles.settings
Date: Sun, 22 Sep 2024 20:19:35 +0000
Message-ID: <343796.patch.3f2574e04e8e@nixpkgs.nixlore.dev>
In-Reply-To: <343796@nixpkgs.nixlore.dev>
References: <343796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343796/commits/3f2574e04e8e8b638fb9e4f713d0880d53033df4
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/nzbhydra2.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/misc/nzbhydra2.nix b/nixos/modules/services/misc/nzbhydra2.nix
index c71e8a92b727..afbe0e12759d 100644
--- a/nixos/modules/services/misc/nzbhydra2.nix
+++ b/nixos/modules/services/misc/nzbhydra2.nix
@@ -23,8 +23,11 @@ in {
   };
 
   config = lib.mkIf cfg.enable {
-    systemd.tmpfiles.rules =
-      [ "d '${cfg.dataDir}' 0700 nzbhydra2 nzbhydra2 - -" ];
+    systemd.tmpfiles.settings."10-nzbhydra2".${cfg.dataDir}.d = {
+      user = "nzbhydra2";
+      group = "nzbhydra2";
+      mode = "0700";
+    };
 
     systemd.services.nzbhydra2 = {
       description = "NZBHydra2";
