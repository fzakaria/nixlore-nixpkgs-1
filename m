From: "Pedro Alves" <pta2002@pta2002.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/cross-seed: create outputDir
Date: Sun, 23 Feb 2025 17:45:13 +0000
Message-ID: <384570.patch.579bf01c3526@nixpkgs.nixlore.dev>
In-Reply-To: <384570@nixpkgs.nixlore.dev>
References: <384570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384570/commits/579bf01c3526b55e8e3f788081b584e29efef40e
X-GitHub-Login: pta2002
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/torrent/cross-seed.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/torrent/cross-seed.nix b/nixos/modules/services/torrent/cross-seed.nix
index 61769fe6006a..b860a0fff550 100644
--- a/nixos/modules/services/torrent/cross-seed.nix
+++ b/nixos/modules/services/torrent/cross-seed.nix
@@ -154,9 +154,16 @@ in
         }
       ];
 
-      systemd.tmpfiles.settings."10-cross-seed"."${cfg.configDir}".d = {
-        inherit (cfg) group user;
-        mode = "700";
+      systemd.tmpfiles.settings."10-cross-seed" = {
+        ${cfg.configDir}.d = {
+          inherit (cfg) group user;
+          mode = "700";
+        };
+
+        ${cfg.settings.outputDir}.d = {
+          inherit (cfg) group user;
+          mode = "750";
+        };
       };
 
       systemd.services.cross-seed = {
