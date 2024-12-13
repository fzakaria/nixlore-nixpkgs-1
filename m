From: "PerchunPak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPluginsUpdater: run using @r-ryantm
Date: Fri, 13 Dec 2024 00:08:20 +0000
Message-ID: <364758.patch.f0e540200231@nixpkgs.nixlore.dev>
In-Reply-To: <364758@nixpkgs.nixlore.dev>
References: <364758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364758/commits/f0e5402002313e88ac889a174f1552d6a10b6437
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/updater.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/updater.nix b/pkgs/applications/editors/vim/plugins/updater.nix
index 41413a5b4c66..6ea8e60448d5 100644
--- a/pkgs/applications/editors/vim/plugins/updater.nix
+++ b/pkgs/applications/editors/vim/plugins/updater.nix
@@ -1,11 +1,13 @@
 {
+  lib,
   buildPythonApplication,
-  nix,
   makeWrapper,
-  python3Packages,
-  lib,
+  nix,
   nix-prefetch-git,
   nurl,
+  python3Packages,
+  vimPluginsUpdater,
+  writeShellScript,
 
   # optional
   neovim-unwrapped,
@@ -48,5 +50,10 @@ buildPythonApplication {
     export PYTHONPATH=pkgs/applications/editors/vim/plugins:maintainers/scripts/pluginupdate-py:$PYTHONPATH
   '';
 
+  passthru.updateScript = writeShellScript "updateScript" ''
+    # don't saturate the update bot connection
+    ${lib.getExe vimPluginsUpdater} --proc 2 update
+  '';
+
   meta.mainProgram = "vim-plugins-updater";
 }
