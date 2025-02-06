From: "Matthieu C." <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] neovim: dont wrap rtp when wrapRc=false
Date: Thu, 06 Feb 2025 23:47:47 +0000
Message-ID: <379953.patch.269d5574f3c1@nixpkgs.nixlore.dev>
In-Reply-To: <379953@nixpkgs.nixlore.dev>
References: <379953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379953/commits/269d5574f3c132fdc3509efeb31c062fae824544
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In home-manager we dont want to add "--set packpatk/rtp" otherwise
packages are loaded twice see:
https://github.com/nix-community/home-manager/pull/5964

Since the wrapper args are easily added by the user (by using `finalAttrs.packpathDirs`), I propose
we dont set them when wrapRc is set as well.
---
 pkgs/applications/editors/neovim/wrapper.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/editors/neovim/wrapper.nix b/pkgs/applications/editors/neovim/wrapper.nix
index 66f219680e5b..6dd637c3d061 100644
--- a/pkgs/applications/editors/neovim/wrapper.nix
+++ b/pkgs/applications/editors/neovim/wrapper.nix
@@ -124,10 +124,6 @@ let
               # vim accepts a limited number of commands so we join all the provider ones
               "--add-flags" ''--cmd "lua ${providerLuaRc}"''
             ]
-            ++ lib.optionals (finalAttrs.packpathDirs.myNeovimPackages.start != [] || finalAttrs.packpathDirs.myNeovimPackages.opt != []) [
-              "--add-flags" ''--cmd "set packpath^=${finalPackdir}"''
-              "--add-flags" ''--cmd "set rtp^=${finalPackdir}"''
-            ]
             ++ lib.optionals finalAttrs.withRuby [
               "--set" "GEM_HOME" "${rubyEnv}/${rubyEnv.ruby.gemPath}"
             ] ++ lib.optionals (finalAttrs.runtimeDeps != []) [
@@ -148,8 +144,15 @@ let
     finalMakeWrapperArgs =
       [ "${neovim-unwrapped}/bin/nvim" "${placeholder "out"}/bin/nvim" ]
       ++ [ "--set" "NVIM_SYSTEM_RPLUGIN_MANIFEST" "${placeholder "out"}/rplugin.vim" ]
-      ++ lib.optionals finalAttrs.wrapRc [ "--add-flags" "-u ${writeText "init.lua" rcContent}" ]
       ++ finalAttrs.generatedWrapperArgs
+      # for home-manager scenario or case the user wants full control over plugins folder/init.lua
+      ++ lib.optionals finalAttrs.wrapRc (
+        [ "--add-flags" "-u ${writeText "init.lua" rcContent}" ]
+        ++ lib.optionals (finalAttrs.packpathDirs.myNeovimPackages.start != [] || finalAttrs.packpathDirs.myNeovimPackages.opt != []) [
+          "--add-flags" ''--cmd "set packpath^=${finalPackdir}"''
+          "--add-flags" ''--cmd "set rtp^=${finalPackdir}"''
+        ]
+        )
       ;
 
     perlEnv = perl.withPackages (p: [ p.NeovimExt p.Appcpanminus ]);
