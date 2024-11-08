From: "Christian Segundo" <christian.segundo@cabify.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nixos/amuled: use systemd.tmpfiles to generate dataDir
Date: Fri, 08 Nov 2024 15:28:56 +0000
Message-ID: <354517.patch.6b565fd1c5f7@nixpkgs.nixlore.dev>
In-Reply-To: <354517@nixpkgs.nixlore.dev>
References: <354517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354517/commits/6b565fd1c5f732f6a2c3ee7537dafbd9e16c160b
X-GitHub-Login: someone-stole-my-name
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/amuled.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/services/networking/amuled.nix b/nixos/modules/services/networking/amuled.nix
index 3a306ff70725..ea1412f6552f 100644
--- a/nixos/modules/services/networking/amuled.nix
+++ b/nixos/modules/services/networking/amuled.nix
@@ -63,6 +63,10 @@ in
         gid = config.ids.gids.amule;
       } ];
 
+    systemd.tmpfiles.rules = [
+      "d '${cfg.dataDir}' 0700 ${cfg.user} ${cfg.group} - -"
+    ];
+
     systemd.services.amuled = {
       description = "AMule daemon";
       wantedBy = [ "multi-user.target" ];
