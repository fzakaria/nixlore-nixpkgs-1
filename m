From: "Matthieu Coudron" <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] vimPlugins: fix the case of nvimRequirecheck (#365018)
Date: Wed, 11 Dec 2024 22:52:24 +0000
Message-ID: <364378.patch.9bfc2016ed94@nixpkgs.nixlore.dev>
In-Reply-To: <364378@nixpkgs.nixlore.dev>
References: <364378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364378/commits/9bfc2016ed94f0a6514382911e1a78919f434695
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems like several 'nvimRequirecheck' have been added instead of 'nvimRequireCheck'.

removed it for neotest-gtest since it makes the build fail apparently
---
 .../editors/vim/plugins/overrides.nix         | 25 ++++++++++---------
 1 file changed, 13 insertions(+), 12 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index a820a83658b6..a74fd4b55ed8 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -1887,7 +1887,7 @@ in
       nvim-nio
       plenary-nvim
     ];
-    nvimRequirecheck = "neotest";
+    nvimRequireCheck = "neotest";
   };
 
   neotest-bash = super.neotest-bash.overrideAttrs {
@@ -1969,7 +1969,8 @@ in
       nvim-nio
       plenary-nvim
     ];
-    nvimRequirecheck = "neotest-gtest";
+    # broken
+    # nvimRequireCheck = "neotest-gtest";
   };
 
   neotest-haskell = super.neotest-haskell.overrideAttrs {
@@ -1985,7 +1986,7 @@ in
       nvim-nio
       plenary-nvim
     ];
-    nvimRequirecheck = "neotest-java";
+    nvimRequireCheck = "neotest-java";
   };
 
   neotest-jest = super.neotest-jest.overrideAttrs {
@@ -2010,7 +2011,7 @@ in
       nvim-nio
       plenary-nvim
     ];
-    nvimRequirecheck = "neotest-pest";
+    nvimRequireCheck = "neotest-pest";
   };
 
   neotest-phpunit = super.neotest-phpunit.overrideAttrs {
@@ -2038,7 +2039,7 @@ in
       nvim-nio
       plenary-nvim
     ];
-    nvimRequirecheck = "neotest-plenary";
+    nvimRequireCheck = "neotest-plenary";
   };
 
   neotest-python = super.neotest-python.overrideAttrs {
@@ -2047,7 +2048,7 @@ in
       nvim-nio
       plenary-nvim
     ];
-    nvimRequirecheck = "neotest-python";
+    nvimRequireCheck = "neotest-python";
   };
 
   neotest-rspec = super.neotest-rspec.overrideAttrs {
@@ -2071,7 +2072,7 @@ in
       nvim-nio
       plenary-nvim
     ];
-    nvimRequirecheck = "neotest-scala";
+    nvimRequireCheck = "neotest-scala";
   };
 
   neotest-testthat = super.neotest-testthat.overrideAttrs {
@@ -2080,7 +2081,7 @@ in
       nvim-nio
       plenary-nvim
     ];
-    nvimRequirecheck = "neotest-testthat";
+    nvimRequireCheck = "neotest-testthat";
   };
 
   neotest-vitest = super.neotest-vitest.overrideAttrs {
@@ -2106,7 +2107,7 @@ in
       plenary-nvim
       nui-nvim
     ];
-    nvimRequirecheck = "neo-tree";
+    nvimRequireCheck = "neo-tree";
   };
 
   netman-nvim = super.netman-nvim.overrideAttrs {
@@ -2136,7 +2137,7 @@ in
 
   noice-nvim = super.noice-nvim.overrideAttrs {
     dependencies = [ self.nui-nvim ];
-    nvimRequirecheck = "noice";
+    nvimRequireCheck = "noice";
   };
 
   none-ls-nvim = super.none-ls-nvim.overrideAttrs {
@@ -2555,7 +2556,7 @@ in
 
   otter-nvim = super.otter-nvim.overrideAttrs {
     dependencies = [ self.nvim-lspconfig ];
-    nvimRequirecheck = "otter";
+    nvimRequireCheck = "otter";
   };
 
   outline-nvim = super.outline-nvim.overrideAttrs {
@@ -3681,7 +3682,7 @@ in
   };
 
   vim-tabby = super.vim-tabby.overrideAttrs {
-    nvimRequirecheck = "tabby";
+    nvimRequireCheck = "tabby";
   };
 
   vim-textobj-entire = super.vim-textobj-entire.overrideAttrs {
