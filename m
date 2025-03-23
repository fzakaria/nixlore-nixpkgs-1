From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/14] vimPlugins.markdown-preview-nvim: move supporting files to patches
Date: Sun, 23 Mar 2025 18:24:40 +0000
Message-ID: <392471.patch.944f6a9e57ac@nixpkgs.nixlore.dev>
In-Reply-To: <392471@nixpkgs.nixlore.dev>
References: <392471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392471/commits/944f6a9e57ac3258a22928b619ba06bc2da6ef68
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fix-node-paths.patch                      | 31 ------------
 .../markdown-preview-nvim/package.json        | 48 -------------------
 .../editors/vim/plugins/overrides.nix         |  4 +-
 .../fix-node-paths.patch                      | 31 ++++++++++++
 .../markdown-preview-nvim/package.json        | 48 +++++++++++++++++++
 5 files changed, 81 insertions(+), 81 deletions(-)
 delete mode 100644 pkgs/applications/editors/vim/plugins/markdown-preview-nvim/fix-node-paths.patch
 delete mode 100644 pkgs/applications/editors/vim/plugins/markdown-preview-nvim/package.json
 create mode 100644 pkgs/applications/editors/vim/plugins/patches/markdown-preview-nvim/fix-node-paths.patch
 create mode 100644 pkgs/applications/editors/vim/plugins/patches/markdown-preview-nvim/package.json

diff --git a/pkgs/applications/editors/vim/plugins/markdown-preview-nvim/fix-node-paths.patch b/pkgs/applications/editors/vim/plugins/markdown-preview-nvim/fix-node-paths.patch
deleted file mode 100644
index ec2408d6f4a8..000000000000
--- a/pkgs/applications/editors/vim/plugins/markdown-preview-nvim/fix-node-paths.patch
+++ /dev/null
@@ -1,31 +0,0 @@
-diff --git a/autoload/health/mkdp.vim b/autoload/health/mkdp.vim
-index 323b57b..8053ea8 100644
---- a/autoload/health/mkdp.vim
-+++ b/autoload/health/mkdp.vim
-@@ -8,8 +8,8 @@ function! health#mkdp#check() abort
-     lua vim.health.info('Pre build: ' .. vim.api.nvim_eval('l:mkdp_server_script'))
-     lua vim.health.info('Pre build version: ' .. vim.fn['mkdp#util#pre_build_version']())
-     lua vim.health.ok('Using pre build')
--  elseif executable('node')
--    lua vim.health.info('Node version: ' .. string.gsub(vim.fn.system('node --version'), '^%s*(.-)%s*$', '%1'))
-+  else
-+    lua vim.health.info('Node version: ' .. string.gsub(vim.fn.system('@node@ --version'), '^%s*(.-)%s*$', '%1'))
-     let l:mkdp_server_script = s:mkdp_root_dir .. '/app/server.js'
-     lua vim.health.info('Script: ' .. vim.api.nvim_eval('l:mkdp_server_script'))
-     lua vim.health.info('Script exists: ' .. vim.fn.filereadable(vim.api.nvim_eval('l:mkdp_server_script')))
-diff --git a/autoload/mkdp/rpc.vim b/autoload/mkdp/rpc.vim
-index b257571..57f04e7 100644
---- a/autoload/mkdp/rpc.vim
-+++ b/autoload/mkdp/rpc.vim
-@@ -41,9 +41,9 @@ function! mkdp#rpc#start_server() abort
-   let l:mkdp_server_script = s:mkdp_root_dir . '/app/bin/markdown-preview-' . mkdp#util#get_platform()
-   if executable(l:mkdp_server_script)
-     let l:cmd = [l:mkdp_server_script, '--path', s:mkdp_root_dir . '/app/server.js']
--  elseif executable('node')
-+  else
-     let l:mkdp_server_script = s:mkdp_root_dir . '/app/index.js'
--    let l:cmd = ['node', l:mkdp_server_script, '--path', s:mkdp_root_dir . '/app/server.js']
-+    let l:cmd = ['@node@', l:mkdp_server_script, '--path', s:mkdp_root_dir . '/app/server.js']
-   endif
-   if exists('l:cmd')
-     if s:is_vim
diff --git a/pkgs/applications/editors/vim/plugins/markdown-preview-nvim/package.json b/pkgs/applications/editors/vim/plugins/markdown-preview-nvim/package.json
deleted file mode 100644
index 4dba5c951f6f..000000000000
--- a/pkgs/applications/editors/vim/plugins/markdown-preview-nvim/package.json
+++ /dev/null
@@ -1,48 +0,0 @@
-{
-  "name": "markdown-preview",
-  "version": "0.0.10",
-  "description": "markdown preview plugin for (neo)vim",
-  "bin": "./app/server.js",
-  "repository": "https://github.com/iamcco/markdown-preview.nvim.git",
-  "author": "年糕小豆汤 <ooiss@qq.com>",
-  "license": "MIT",
-  "private": true,
-  "scripts": {
-    "watch": "tsc -w -p ./",
-    "build-app": "cd app && rm -rf ./.next && next build && next export",
-    "build-lib": "tsc -p ./",
-    "build": "tsc -p ./ && cd app && rm -rf ./.next && next build && next export && yarn && pkg --targets node16-linux-x64,node16-macos-x64,node16-win-x64 --out-path ./bin . && rm -rf ./node_modules ./.next"
-  },
-  "dependencies": {
-    "@chemzqm/neovim": "^5.7.9",
-    "chart.js": "^2.7.3",
-    "highlight.js": "^10.4.1",
-    "log4js": "^6.4.0",
-    "markdown-it": "^12.3.2",
-    "markdown-it-anchor": "^5.2.4",
-    "markdown-it-deflist": "^2.0.3",
-    "markdown-it-emoji": "^1.4.0",
-    "markdown-it-footnote": "^3.0.1",
-    "markdown-it-task-lists": "^2.1.1",
-    "markdown-it-toc-done-right": "^4.0.1",
-    "md-it-meta": "^0.0.2",
-    "msgpack-lite": "^0.1.26",
-    "next": "^7.0.2",
-    "next-routes": "^1.4.2",
-    "plantuml-encoder": "^1.4.0",
-    "react": "^16.5.2",
-    "react-dom": "^16.5.2",
-    "socket.io": "^2.1.1",
-    "socket.io-client": "^2.1.1"
-  },
-  "devDependencies": {
-    "@types/node": "16",
-    "pkg": "^5.6.0",
-    "prettier": "^2.6.2",
-    "tslint": "^6.1.3",
-    "tslint-config-prettier": "^1.18.0",
-    "tslint-plugin-prettier": "^2.3.0",
-    "typescript": "^4.6.4",
-    "yuuko-tsconfig": "^1.0.0"
-  }
-}
diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 4254136fef87..2f1eeab649f0 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -1757,7 +1757,7 @@ in
       # We only need its dependencies `node-modules`.
       nodeDep = mkYarnModules rec {
         inherit (super.markdown-preview-nvim) pname version;
-        packageJSON = ./markdown-preview-nvim/package.json;
+        packageJSON = ./patches/markdown-preview-nvim/package.json;
         yarnLock = "${super.markdown-preview-nvim.src}/yarn.lock";
         offlineCache = fetchYarnDeps {
           inherit yarnLock;
@@ -1767,7 +1767,7 @@ in
     in
     super.markdown-preview-nvim.overrideAttrs {
       patches = [
-        (replaceVars ./markdown-preview-nvim/fix-node-paths.patch {
+        (replaceVars ./patches/markdown-preview-nvim/fix-node-paths.patch {
           node = "${nodejs}/bin/node";
         })
       ];
diff --git a/pkgs/applications/editors/vim/plugins/patches/markdown-preview-nvim/fix-node-paths.patch b/pkgs/applications/editors/vim/plugins/patches/markdown-preview-nvim/fix-node-paths.patch
new file mode 100644
index 000000000000..ec2408d6f4a8
--- /dev/null
+++ b/pkgs/applications/editors/vim/plugins/patches/markdown-preview-nvim/fix-node-paths.patch
@@ -0,0 +1,31 @@
+diff --git a/autoload/health/mkdp.vim b/autoload/health/mkdp.vim
+index 323b57b..8053ea8 100644
+--- a/autoload/health/mkdp.vim
++++ b/autoload/health/mkdp.vim
+@@ -8,8 +8,8 @@ function! health#mkdp#check() abort
+     lua vim.health.info('Pre build: ' .. vim.api.nvim_eval('l:mkdp_server_script'))
+     lua vim.health.info('Pre build version: ' .. vim.fn['mkdp#util#pre_build_version']())
+     lua vim.health.ok('Using pre build')
+-  elseif executable('node')
+-    lua vim.health.info('Node version: ' .. string.gsub(vim.fn.system('node --version'), '^%s*(.-)%s*$', '%1'))
++  else
++    lua vim.health.info('Node version: ' .. string.gsub(vim.fn.system('@node@ --version'), '^%s*(.-)%s*$', '%1'))
+     let l:mkdp_server_script = s:mkdp_root_dir .. '/app/server.js'
+     lua vim.health.info('Script: ' .. vim.api.nvim_eval('l:mkdp_server_script'))
+     lua vim.health.info('Script exists: ' .. vim.fn.filereadable(vim.api.nvim_eval('l:mkdp_server_script')))
+diff --git a/autoload/mkdp/rpc.vim b/autoload/mkdp/rpc.vim
+index b257571..57f04e7 100644
+--- a/autoload/mkdp/rpc.vim
++++ b/autoload/mkdp/rpc.vim
+@@ -41,9 +41,9 @@ function! mkdp#rpc#start_server() abort
+   let l:mkdp_server_script = s:mkdp_root_dir . '/app/bin/markdown-preview-' . mkdp#util#get_platform()
+   if executable(l:mkdp_server_script)
+     let l:cmd = [l:mkdp_server_script, '--path', s:mkdp_root_dir . '/app/server.js']
+-  elseif executable('node')
++  else
+     let l:mkdp_server_script = s:mkdp_root_dir . '/app/index.js'
+-    let l:cmd = ['node', l:mkdp_server_script, '--path', s:mkdp_root_dir . '/app/server.js']
++    let l:cmd = ['@node@', l:mkdp_server_script, '--path', s:mkdp_root_dir . '/app/server.js']
+   endif
+   if exists('l:cmd')
+     if s:is_vim
diff --git a/pkgs/applications/editors/vim/plugins/patches/markdown-preview-nvim/package.json b/pkgs/applications/editors/vim/plugins/patches/markdown-preview-nvim/package.json
new file mode 100644
index 000000000000..4dba5c951f6f
--- /dev/null
+++ b/pkgs/applications/editors/vim/plugins/patches/markdown-preview-nvim/package.json
@@ -0,0 +1,48 @@
+{
+  "name": "markdown-preview",
+  "version": "0.0.10",
+  "description": "markdown preview plugin for (neo)vim",
+  "bin": "./app/server.js",
+  "repository": "https://github.com/iamcco/markdown-preview.nvim.git",
+  "author": "年糕小豆汤 <ooiss@qq.com>",
+  "license": "MIT",
+  "private": true,
+  "scripts": {
+    "watch": "tsc -w -p ./",
+    "build-app": "cd app && rm -rf ./.next && next build && next export",
+    "build-lib": "tsc -p ./",
+    "build": "tsc -p ./ && cd app && rm -rf ./.next && next build && next export && yarn && pkg --targets node16-linux-x64,node16-macos-x64,node16-win-x64 --out-path ./bin . && rm -rf ./node_modules ./.next"
+  },
+  "dependencies": {
+    "@chemzqm/neovim": "^5.7.9",
+    "chart.js": "^2.7.3",
+    "highlight.js": "^10.4.1",
+    "log4js": "^6.4.0",
+    "markdown-it": "^12.3.2",
+    "markdown-it-anchor": "^5.2.4",
+    "markdown-it-deflist": "^2.0.3",
+    "markdown-it-emoji": "^1.4.0",
+    "markdown-it-footnote": "^3.0.1",
+    "markdown-it-task-lists": "^2.1.1",
+    "markdown-it-toc-done-right": "^4.0.1",
+    "md-it-meta": "^0.0.2",
+    "msgpack-lite": "^0.1.26",
+    "next": "^7.0.2",
+    "next-routes": "^1.4.2",
+    "plantuml-encoder": "^1.4.0",
+    "react": "^16.5.2",
+    "react-dom": "^16.5.2",
+    "socket.io": "^2.1.1",
+    "socket.io-client": "^2.1.1"
+  },
+  "devDependencies": {
+    "@types/node": "16",
+    "pkg": "^5.6.0",
+    "prettier": "^2.6.2",
+    "tslint": "^6.1.3",
+    "tslint-config-prettier": "^1.18.0",
+    "tslint-plugin-prettier": "^2.3.0",
+    "typescript": "^4.6.4",
+    "yuuko-tsconfig": "^1.0.0"
+  }
+}
