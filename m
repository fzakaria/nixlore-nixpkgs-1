From: "Marc Jakobi" <marc.jakobi@tiko.energy>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildNeovimPlugin: apply luarocks -> plugin conversion to dependencies
Date: Sun, 14 Apr 2024 00:21:55 +0000
Message-ID: <303927.patch.39e6d85890d5@nixpkgs.nixlore.dev>
In-Reply-To: <303927@nixpkgs.nixlore.dev>
References: <303927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303927/commits/39e6d85890d5843ea7f3f8586d4255bbcb27510e
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/neovim/build-neovim-plugin.nix    | 25 ++++++++++++++++---
 1 file changed, 21 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/neovim/build-neovim-plugin.nix b/pkgs/applications/editors/neovim/build-neovim-plugin.nix
index 9d9778c1fe3b..7d206beed99e 100644
--- a/pkgs/applications/editors/neovim/build-neovim-plugin.nix
+++ b/pkgs/applications/editors/neovim/build-neovim-plugin.nix
@@ -19,14 +19,31 @@ in
     let
       originalLuaDrv = lua.pkgs.${luaAttr};
 
+      extraConfig = ''
+        -- to create a flat hierarchy
+        lua_modules_path = "lua"
+      '';
+
       luaDrv = originalLuaDrv.overrideAttrs (oa: {
         version = attrs.version or oa.version;
         rockspecVersion = oa.rockspecVersion;
 
-        extraConfig = ''
-          -- to create a flat hierarchy
-          lua_modules_path = "lua"
-        '';
+        # the flat hierarchy needs to be applied to build backends,
+        # otherwise luarocks won't find them.
+        nativeBuildInputs = map (drv: drv.overrideAttrs (_: {
+          inherit extraConfig;
+        })) (oa.nativeBuildInputs or []);
+
+        # TODO: This should probably be applied recursively to luarocks packages
+        propagatedBuildInputs = map (drv: drv.overrideAttrs (oa': {
+          inherit extraConfig;
+          nativeBuildInputs = oa'.nativeBuildInputs or [] ++ [
+            lua.pkgs.luarocksMoveDataFolder
+          ];
+        })) (oa.propagatedBuildInputs or []);
+
+        inherit extraConfig;
+
       });
 
       finalDrv = toVimPlugin (luaDrv.overrideAttrs(oa: attrs // {
