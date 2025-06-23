From: "MysterOak" <50403563+MysterOak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix dataDir option audiobookshelf.nix
Date: Mon, 23 Jun 2025 13:05:06 +0000
Message-ID: <419253.patch.57bfe41ecc35@nixpkgs.nixlore.dev>
In-Reply-To: <419253@nixpkgs.nixlore.dev>
References: <419253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419253/commits/57bfe41ecc3542102753c2a96014e667d14dc5b0
X-GitHub-Login: MysterOak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Made dataDir more practical, as the old state made changing the default dir a chore.
---
 nixos/modules/services/web-apps/audiobookshelf.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/web-apps/audiobookshelf.nix b/nixos/modules/services/web-apps/audiobookshelf.nix
index d72bdd95ad60..1394fa62300c 100644
--- a/nixos/modules/services/web-apps/audiobookshelf.nix
+++ b/nixos/modules/services/web-apps/audiobookshelf.nix
@@ -18,8 +18,8 @@ in
       package = mkPackageOption pkgs "audiobookshelf" { };
 
       dataDir = mkOption {
-        description = "Path to Audiobookshelf config and metadata inside of /var/lib.";
-        default = "audiobookshelf";
+        description = "Path to Audiobookshelf config and metadata.";
+        default = "/var/lib/audiobookshelf";
         type = types.str;
       };
 
@@ -68,7 +68,7 @@ in
         User = cfg.user;
         Group = cfg.group;
         StateDirectory = cfg.dataDir;
-        WorkingDirectory = "/var/lib/${cfg.dataDir}";
+        WorkingDirectory = cfg.dataDir;
         ExecStart = "${cfg.package}/bin/audiobookshelf --host ${cfg.host} --port ${toString cfg.port}";
         Restart = "on-failure";
       };
