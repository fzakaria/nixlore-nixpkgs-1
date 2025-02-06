From: "Matthieu C." <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fixup! neovim: dont wrap rtp when wrapRc=false
Date: Thu, 06 Feb 2025 23:47:48 +0000
Message-ID: <379953.patch.e179bf087a24@nixpkgs.nixlore.dev>
In-Reply-To: <379953@nixpkgs.nixlore.dev>
References: <379953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379953/commits/e179bf087a24b1035d19b2b6264ce2225208969f
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/neovim/wrapper.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/neovim/wrapper.nix b/pkgs/applications/editors/neovim/wrapper.nix
index 6dd637c3d061..eda11a362c91 100644
--- a/pkgs/applications/editors/neovim/wrapper.nix
+++ b/pkgs/applications/editors/neovim/wrapper.nix
@@ -48,6 +48,11 @@ let
     # set to false if you want to control where to save the generated config
     # (e.g., in ~/.config/init.vim or project/.nvimrc)
     , wrapRc ? true
+
+    # appends `--set packpath=... --set rtp^=...` to the wrapper
+    # hopefully we can get rid of it
+    , wrapPackpath ? true
+
     # vimL code that should be sourced as part of the generated init.lua file
     , neovimRcContent ? null
     # lua code to put into the generated init.lua file
@@ -146,13 +151,11 @@ let
       ++ [ "--set" "NVIM_SYSTEM_RPLUGIN_MANIFEST" "${placeholder "out"}/rplugin.vim" ]
       ++ finalAttrs.generatedWrapperArgs
       # for home-manager scenario or case the user wants full control over plugins folder/init.lua
-      ++ lib.optionals finalAttrs.wrapRc (
-        [ "--add-flags" "-u ${writeText "init.lua" rcContent}" ]
-        ++ lib.optionals (finalAttrs.packpathDirs.myNeovimPackages.start != [] || finalAttrs.packpathDirs.myNeovimPackages.opt != []) [
+      ++ lib.optionals finalAttrs.wrapRc [ "--add-flags" "-u ${writeText "init.lua" rcContent}" ]
+      ++ lib.optionals (wrapPackpath && (finalAttrs.packpathDirs.myNeovimPackages.start != [] || finalAttrs.packpathDirs.myNeovimPackages.opt != [])) [
           "--add-flags" ''--cmd "set packpath^=${finalPackdir}"''
           "--add-flags" ''--cmd "set rtp^=${finalPackdir}"''
         ]
-        )
       ;
 
     perlEnv = perl.withPackages (p: [ p.NeovimExt p.Appcpanminus ]);
