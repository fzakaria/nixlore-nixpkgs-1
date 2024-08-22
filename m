From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 075/100] nixos/pict-rs: fix environment variable name
Date: Thu, 22 Aug 2024 10:52:23 +0000
Message-ID: <336519.patch.2884c0ae9345@nixpkgs.nixlore.dev>
In-Reply-To: <336519@nixpkgs.nixlore.dev>
References: <336519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336519/commits/2884c0ae9345a3c67431da6ef70e944e34415da1
X-GitHub-Login: RCoeurjoly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks to @marius851000 for reporting this issue. I assume it probably
changed in 0.5 or something.
---
 nixos/modules/services/web-apps/pict-rs.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/pict-rs.nix b/nixos/modules/services/web-apps/pict-rs.nix
index 07f84578a59b..2050348962c4 100644
--- a/nixos/modules/services/web-apps/pict-rs.nix
+++ b/nixos/modules/services/web-apps/pict-rs.nix
@@ -86,7 +86,7 @@ in
         } else {
           PICTRS__REPO__PATH = if cfg.repoPath != null then cfg.repoPath else "${cfg.dataDir}/sled-repo";
           PICTRS__STORE__PATH = if cfg.storePath != null then cfg.storePath else "${cfg.dataDir}/files";
-          PICTRS__SERVER__ADDR = "${cfg.address}:${toString cfg.port}";
+          PICTRS__SERVER__ADDRESS = "${cfg.address}:${toString cfg.port}";
         };
       wantedBy = [ "multi-user.target" ];
       serviceConfig = {
