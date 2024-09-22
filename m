From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/64] nixos/bee: tmpfiles.rules -> tmpfiles.settings
Date: Sun, 22 Sep 2024 20:19:23 +0000
Message-ID: <343796.patch.b451bb35695f@nixpkgs.nixlore.dev>
In-Reply-To: <343796@nixpkgs.nixlore.dev>
References: <343796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343796/commits/b451bb35695fc85a4aee035cdf30c90e58217728
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/bee.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/networking/bee.nix b/nixos/modules/services/networking/bee.nix
index 6f3f7af607fb..484c83598c27 100644
--- a/nixos/modules/services/networking/bee.nix
+++ b/nixos/modules/services/networking/bee.nix
@@ -80,9 +80,10 @@ in {
 
     systemd.packages = [ cfg.package ]; # include the upstream bee.service file
 
-    systemd.tmpfiles.rules = [
-      "d '${cfg.settings.data-dir}' 0750 ${cfg.user} ${cfg.group}"
-    ];
+    systemd.tmpfiles.settings."10-bee".${cfg.settings.data-dir}.d = {
+      inherit (cfg) user group;
+      mode = "0750";
+    };
 
     systemd.services.bee = {
       wantedBy = [ "multi-user.target" ];
