From: "Christian Segundo" <christian.segundo@cabify.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/amuled: use the new systemd.tmpfiles.settings interface
Date: Fri, 08 Nov 2024 15:28:58 +0000
Message-ID: <354517.patch.c33119623ffc@nixpkgs.nixlore.dev>
In-Reply-To: <354517@nixpkgs.nixlore.dev>
References: <354517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354517/commits/c33119623ffc21b8e545538922a0788939d3c620
X-GitHub-Login: someone-stole-my-name
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/amuled.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/networking/amuled.nix b/nixos/modules/services/networking/amuled.nix
index a302b010f64a..7bc9be77c89a 100644
--- a/nixos/modules/services/networking/amuled.nix
+++ b/nixos/modules/services/networking/amuled.nix
@@ -63,9 +63,10 @@ in
         gid = config.ids.gids.amule;
       } ];
 
-    systemd.tmpfiles.rules = [
-      "d '${cfg.dataDir}' 0700 ${cfg.user} ${cfg.group} - -"
-    ];
+    systemd.tmpfiles.settings."10-amuled".${cfg.dataDir}.d = {
+      inherit (cfg) user group;
+      mode = "0700";
+    };
 
     systemd.services.amuled = {
       description = "AMule daemon";
