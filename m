From: "magic_rb" <richard@brezak.sk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildbot: fix setting `package` to a drv from a different nixpkgs
Date: Sat, 02 Nov 2024 16:13:53 +0000
Message-ID: <353161.patch.3b8c814fdc9a@nixpkgs.nixlore.dev>
In-Reply-To: <353161@nixpkgs.nixlore.dev>
References: <353161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353161/commits/3b8c814fdc9a6054b400aa1262f1e18584fe8229
X-GitHub-Login: MagicRB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: magic_rb <richard@brezak.sk>
---
 .../modules/services/continuous-integration/buildbot/master.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/continuous-integration/buildbot/master.nix b/nixos/modules/services/continuous-integration/buildbot/master.nix
index b4cad5ee23c1..3e8fe6d921f8 100644
--- a/nixos/modules/services/continuous-integration/buildbot/master.nix
+++ b/nixos/modules/services/continuous-integration/buildbot/master.nix
@@ -5,7 +5,7 @@ let
   opt = options.services.buildbot-master;
 
   package = cfg.package.python.pkgs.toPythonModule cfg.package;
-  python = package.pythonModule;
+  python = cfg.package.python;
 
   escapeStr = lib.escape [ "'" ];
 
