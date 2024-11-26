From: "PerchunPak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.smart-open-nvim: add ripgrep patch
Date: Tue, 26 Nov 2024 16:31:39 +0000
Message-ID: <359333.patch.d0ae47620e21@nixpkgs.nixlore.dev>
In-Reply-To: <359333@nixpkgs.nixlore.dev>
References: <359333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359333/commits/d0ae47620e212703e9b124f53c7e85a2d8be91d4
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/overrides.nix |  5 +++++
 .../plugins/patches/smart-open.nvim/fix-paths.patch | 13 +++++++++++++
 2 files changed, 18 insertions(+)
 create mode 100644 pkgs/applications/editors/vim/plugins/patches/smart-open.nvim/fix-paths.patch

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 4c06e26b91ca..d3da45404139 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -2125,6 +2125,11 @@ in
       telescope-nvim
       sqlite-lua
     ];
+
+    patches = [ ./patches/smart-open.nvim/fix-paths.patch ];
+    postPatch = ''
+      substituteInPlace lua/telescope/_extensions/smart_open/file_scanner.lua --replace-fail '@rg@' ${ripgrep}/bin/rg
+    '';
   };
 
   sniprun =
diff --git a/pkgs/applications/editors/vim/plugins/patches/smart-open.nvim/fix-paths.patch b/pkgs/applications/editors/vim/plugins/patches/smart-open.nvim/fix-paths.patch
new file mode 100644
index 000000000000..7e45c5973f5c
--- /dev/null
+++ b/pkgs/applications/editors/vim/plugins/patches/smart-open.nvim/fix-paths.patch
@@ -0,0 +1,13 @@
+diff --git a/lua/telescope/_extensions/smart_open/file_scanner.lua b/lua/telescope/_extensions/smart_open/file_scanner.lua
+index 1cba423..cb20ea7 100644
+--- a/lua/telescope/_extensions/smart_open/file_scanner.lua
++++ b/lua/telescope/_extensions/smart_open/file_scanner.lua
+@@ -69,7 +69,7 @@ local function ripgrep_scan(basedir, ignore_patterns, on_insert, on_complete)
+   local stop
+
+   local start_time
+-  stop = spawn("rg", { args = args, cwd = basedir }, {
++  stop = spawn("@rg@", { args = args, cwd = basedir }, {
+     stdout = function(_, chunk)
+       if not start_time then
+         start_time = vim.loop.uptime()
