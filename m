From: "Matthieu C." <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] neovim.tests: add a test for passthru.initRc
Date: Wed, 25 Sep 2024 22:55:17 +0000
Message-ID: <344541.patch.7da346bb5723@nixpkgs.nixlore.dev>
In-Reply-To: <344541@nixpkgs.nixlore.dev>
References: <344541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344541/commits/7da346bb57236b4ab88363f3cce66c2604c00bd0
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/neovim/tests/default.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/neovim/tests/default.nix b/pkgs/applications/editors/neovim/tests/default.nix
index 14d682e14e43..a5443ab4896c 100644
--- a/pkgs/applications/editors/neovim/tests/default.nix
+++ b/pkgs/applications/editors/neovim/tests/default.nix
@@ -101,8 +101,18 @@ in
   ### neovim tests
   ##################
   nvim_with_plugins = wrapNeovim2 "-with-plugins" nvimConfNix;
+  nvim_singlelines = wrapNeovim2 "-single-lines" nvimConfSingleLines;
+
+  # test that passthru.initRc hasn't changed
+  passthruInitRc = runTest nvim_singlelines ''
+    INITRC=${pkgs.writeTextFile { name = "initrc"; text = nvim_singlelines.passthru.initRc; }}
+    assertFileContent \
+      $INITRC \
+      "${./init-single-lines.vim}"
+  '';
 
-  singlelinesconfig = runTest (wrapNeovim2 "-single-lines" nvimConfSingleLines) ''
+  # test single line concatenation
+  singlelinesconfig = runTest nvim_singlelines ''
       assertFileContains \
         "$luarcGeneric" \
         "vim.cmd.source \"/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-init.vim"
@@ -127,6 +137,7 @@ in
     viAlias = true;
   };
 
+  # test it still works with vim-plug
   nvim_with_plug = neovim.override {
     extraName = "-with-plug";
     configure.packages.plugins = with pkgs.vimPlugins; {
