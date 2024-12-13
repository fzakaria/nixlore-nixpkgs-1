From: "Matthieu C." <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins: fix the case of nvimRequirecheck
Date: Fri, 13 Dec 2024 20:58:11 +0000
Message-ID: <365018.patch.aab014c8b487@nixpkgs.nixlore.dev>
In-Reply-To: <365018@nixpkgs.nixlore.dev>
References: <365018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365018/commits/aab014c8b4872607d2680d6380d7daede1087f65
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems like several 'nvimRequirecheck' have been added instead of 'nvimRequireCheck'

removed it for neotest-gtest since it makes the build fail apparently
---
 .../editors/vim/plugins/overrides.nix         | 25 ++++++++++---------
 1 file changed, 13 insertions(+), 12 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 465d3dd7b588..88b7536b3af6 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -1880,7 +1880,7 @@ in
       nvim-nio
       plenary-nvim
     ];
-    nvimRequirecheck = "neotest";
+    nvimRequireCheck = "neotest";
   };
 
   neotest-bash = super.neotest-bash.overrideAttrs {
@@ -1962,7 +1962,8 @@ in
       nvim-nio
       plenary-nvim
     ];
-    nvimRequirecheck = "neotest-gtest";
+    # broken
+    # nvimRequireCheck = "neotest-gtest";
   };
 
   neotest-haskell = super.neotest-haskell.overrideAttrs {
@@ -1978,7 +1979,7 @@ in
       nvim-nio
       plenary-nvim
     ];
-    nvimRequirecheck = "neotest-java";
+    nvimRequireCheck = "neotest-java";
   };
 
   neotest-jest = super.neotest-jest.overrideAttrs {
@@ -2003,7 +2004,7 @@ in
       nvim-nio
       plenary-nvim
     ];
-    nvimRequirecheck = "neotest-pest";
+    nvimRequireCheck = "neotest-pest";
   };
 
   neotest-phpunit = super.neotest-phpunit.overrideAttrs {
@@ -2031,7 +2032,7 @@ in
       nvim-nio
       plenary-nvim
     ];
-    nvimRequirecheck = "neotest-plenary";
+    nvimRequireCheck = "neotest-plenary";
   };
 
   neotest-python = super.neotest-python.overrideAttrs {
@@ -2040,7 +2041,7 @@ in
       nvim-nio
       plenary-nvim
     ];
-    nvimRequirecheck = "neotest-python";
+    nvimRequireCheck = "neotest-python";
   };
 
   neotest-rspec = super.neotest-rspec.overrideAttrs {
@@ -2064,7 +2065,7 @@ in
       nvim-nio
       plenary-nvim
     ];
-    nvimRequirecheck = "neotest-scala";
+    nvimRequireCheck = "neotest-scala";
   };
 
   neotest-testthat = super.neotest-testthat.overrideAttrs {
@@ -2073,7 +2074,7 @@ in
       nvim-nio
       plenary-nvim
     ];
-    nvimRequirecheck = "neotest-testthat";
+    nvimRequireCheck = "neotest-testthat";
   };
 
   neotest-vitest = super.neotest-vitest.overrideAttrs {
@@ -2099,7 +2100,7 @@ in
       plenary-nvim
       nui-nvim
     ];
-    nvimRequirecheck = "neo-tree";
+    nvimRequireCheck = "neo-tree";
   };
 
   netman-nvim = super.netman-nvim.overrideAttrs {
@@ -2129,7 +2130,7 @@ in
 
   noice-nvim = super.noice-nvim.overrideAttrs {
     dependencies = [ self.nui-nvim ];
-    nvimRequirecheck = "noice";
+    nvimRequireCheck = "noice";
   };
 
   none-ls-nvim = super.none-ls-nvim.overrideAttrs {
@@ -2548,7 +2549,7 @@ in
 
   otter-nvim = super.otter-nvim.overrideAttrs {
     dependencies = [ self.nvim-lspconfig ];
-    nvimRequirecheck = "otter";
+    nvimRequireCheck = "otter";
   };
 
   outline-nvim = super.outline-nvim.overrideAttrs {
@@ -3670,7 +3671,7 @@ in
   };
 
   vim-tabby = super.vim-tabby.overrideAttrs {
-    nvimRequirecheck = "tabby";
+    nvimRequireCheck = "tabby";
   };
 
   vim-textobj-entire = super.vim-textobj-entire.overrideAttrs {
