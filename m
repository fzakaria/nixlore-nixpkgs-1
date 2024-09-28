From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vimPlugins.neorg: add test
Date: Sat, 28 Sep 2024 21:36:50 +0000
Message-ID: <345188.patch.a7b039d4afc7@nixpkgs.nixlore.dev>
In-Reply-To: <345188@nixpkgs.nixlore.dev>
References: <345188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345188/commits/a7b039d4afc7afab2e2077eb2223cbda1ddefee1
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/overrides.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index bf8e1b868247..2caf607e159c 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -1239,7 +1239,12 @@ in
     dependencies = with self; [ plenary-nvim ];
   };
 
-  neorg = neovimUtils.buildNeovimPlugin { luaAttr = luaPackages.neorg; };
+  neorg = neovimUtils.buildNeovimPlugin {
+    luaAttr = luaPackages.neorg;
+
+    doInstallCheck = true;
+    nvimRequireCheck = "neorg";
+  };
 
   neotest = super.neotest.overrideAttrs {
     dependencies = with self; [ nvim-nio plenary-nvim ];
