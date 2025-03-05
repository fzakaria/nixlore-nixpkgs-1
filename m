From: "linsui" <36977733+linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.orgmode: fix tree-sitter-org error
Date: Wed, 05 Mar 2025 08:31:10 +0000
Message-ID: <387235.patch.91943aaa5ff3@nixpkgs.nixlore.dev>
In-Reply-To: <387235@nixpkgs.nixlore.dev>
References: <387235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387235/commits/91943aaa5ff38714a266f2363a3602472418a09d
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/overrides.nix | 4 ----
 pkgs/development/lua-modules/overrides.nix          | 8 +++-----
 2 files changed, 3 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 469e148715fe..b9e563875b18 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -2631,10 +2631,6 @@ in
     ];
   };
 
-  orgmode = super.orgmode.overrideAttrs {
-    dependencies = with self; [ (nvim-treesitter.withPlugins (p: [ p.org ])) ];
-  };
-
   otter-nvim = super.otter-nvim.overrideAttrs {
     dependencies = [ self.nvim-lspconfig ];
   };
diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
index 3d274be28b21..984d05850bf3 100644
--- a/pkgs/development/lua-modules/overrides.nix
+++ b/pkgs/development/lua-modules/overrides.nix
@@ -1114,15 +1114,13 @@ in
   orgmode = prev.orgmode.overrideAttrs (oa: {
     # Patch in tree-sitter-orgmode dependency
     postPatch = ''
-      substituteInPlace lua/orgmode/utils/treesitter/install.lua \
+      substituteInPlace lua/orgmode/utils/treesitter/install.lua lua/orgmode/health.lua \
         --replace-fail \
           "pcall(vim.treesitter.language.add, 'org')" \
           "pcall(function() vim.treesitter.language.add('org', { path = '${final.tree-sitter-orgmode}/lib/lua/${final.tree-sitter-orgmode.lua.luaversion}/parser/org.so'}) end)"
 
-      substituteInPlace lua/orgmode/health.lua \
-        --replace-fail \
-          "pcall(vim.treesitter.language.add, 'org')" \
-          "pcall(function() vim.treesitter.language.add('org', { path = '${final.tree-sitter-orgmode}/lib/lua/${final.tree-sitter-orgmode.lua.luaversion}/parser/org.so'}) end)"
+      substituteInPlace lua/orgmode/utils/treesitter/install.lua \
+        --replace-fail "if M.outdated() then" "if false then"
     '';
   });
 
