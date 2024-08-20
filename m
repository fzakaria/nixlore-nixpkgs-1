From: "Matthieu C." <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] buildVimPlugin: enable structuredAttrs
Date: Tue, 20 Aug 2024 10:56:20 +0000
Message-ID: <336042.patch.e9f4eb9728aa@nixpkgs.nixlore.dev>
In-Reply-To: <336042@nixpkgs.nixlore.dev>
References: <336042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336042/commits/e9f4eb9728aa3851196bb964975195d120d11d5c
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it's a cool feature, let's enable it before release to find issues early

the neovimRequireCheckHook needed changes since now 'dependencies' is
seen as a bash array instead of a string:
1. we first expand it as a string
2. we replace ' ' with ',' (as before)
---
 pkgs/applications/editors/vim/plugins/build-vim-plugin.nix   | 1 +
 .../editors/vim/plugins/neovim-require-check-hook.sh         | 5 ++++-
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vim/plugins/build-vim-plugin.nix b/pkgs/applications/editors/vim/plugins/build-vim-plugin.nix
index fabdccd4e12a..b746e186644e 100644
--- a/pkgs/applications/editors/vim/plugins/build-vim-plugin.nix
+++ b/pkgs/applications/editors/vim/plugins/build-vim-plugin.nix
@@ -24,6 +24,7 @@
       drv = stdenv.mkDerivation (attrs // {
         name = lib.warnIf (attrs ? vimprefix) "The 'vimprefix' is now hardcoded in toVimPlugin" name;
 
+        __structuredAttrs = true;
         inherit unpackPhase configurePhase buildPhase addonInfo preInstall postInstall;
 
         installPhase = ''
diff --git a/pkgs/applications/editors/vim/plugins/neovim-require-check-hook.sh b/pkgs/applications/editors/vim/plugins/neovim-require-check-hook.sh
index c207a58e4f49..1808442327a1 100644
--- a/pkgs/applications/editors/vim/plugins/neovim-require-check-hook.sh
+++ b/pkgs/applications/editors/vim/plugins/neovim-require-check-hook.sh
@@ -1,3 +1,4 @@
+#shellcheck shell=bash
 # Setup hook for checking whether Python imports succeed
 echo "Sourcing neovim-require-check-hook.sh"
 
@@ -9,8 +10,10 @@ neovimRequireCheckHook () {
 
 		# editorconfig-checker-disable
         export HOME="$TMPDIR"
+
+        local deps="${dependencies[*]}"
         @nvimBinary@ -es --headless -n -u NONE -i NONE --clean -V1 \
-            --cmd "set rtp+=$out,${dependencies// /,}" \
+            --cmd "set rtp+=$out,${deps// /,}" \
             --cmd "lua require('$nvimRequireCheck')"
     fi
 }
