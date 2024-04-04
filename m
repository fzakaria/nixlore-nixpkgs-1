From: "Mathew Polzin" <matt.polzin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neovimUtils.makeNeovimConfig: add support for passthru lua plugin dependencies
Date: Thu, 04 Apr 2024 15:14:33 +0000
Message-ID: <301573.patch.b2804f67aa24@nixpkgs.nixlore.dev>
In-Reply-To: <301573@nixpkgs.nixlore.dev>
References: <301573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301573/commits/b2804f67aa247a34dbaae1920b3379f98bd5df06
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/neovim/utils.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/neovim/utils.nix b/pkgs/applications/editors/neovim/utils.nix
index 865c52193281..1be2c52381b6 100644
--- a/pkgs/applications/editors/neovim/utils.nix
+++ b/pkgs/applications/editors/neovim/utils.nix
@@ -78,7 +78,10 @@ let
         ++ (extraPython3Packages ps)
         ++ (lib.concatMap (f: f ps) pluginPython3Packages));
 
-      luaEnv = neovim-unwrapped.lua.withPackages(extraLuaPackages);
+      pluginLuaPackages = getDeps "luaDependencies" requiredPlugins;
+      luaEnv = neovim-unwrapped.lua.withPackages(ps:
+        (extraLuaPackages ps)
+        ++ (lib.concatMap (f: f ps) pluginLuaPackages));
 
       # as expected by packdir
       packpathDirs.myNeovimPackages = myVimPackage;
