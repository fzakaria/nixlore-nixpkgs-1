From: "Christian Segundo" <christian.segundo@cabify.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixos/amuled: use environment.HOME instead of serviceConfig.Environment
Date: Fri, 08 Nov 2024 15:28:57 +0000
Message-ID: <354517.patch.a11b428ba88e@nixpkgs.nixlore.dev>
In-Reply-To: <354517@nixpkgs.nixlore.dev>
References: <354517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354517/commits/a11b428ba88efea016031b468872a91fb93b0e1c
X-GitHub-Login: someone-stole-my-name
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To make it easier to override
---
 nixos/modules/services/networking/amuled.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/amuled.nix b/nixos/modules/services/networking/amuled.nix
index ea1412f6552f..a302b010f64a 100644
--- a/nixos/modules/services/networking/amuled.nix
+++ b/nixos/modules/services/networking/amuled.nix
@@ -71,9 +71,9 @@ in
       description = "AMule daemon";
       wantedBy = [ "multi-user.target" ];
       after = [ "network.target" ];
+      environment.HOME = cfg.dataDir;
 
       serviceConfig = {
-        Environment = [ "HOME=${cfg.dataDir}" ];
         Type = "forking";
         User = "${cfg.user}";
         WorkingDirectory = cfg.dataDir;
