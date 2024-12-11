From: "Matthieu C." <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] vimPlugins: move check hooks to nativeCheckInputs
Date: Wed, 11 Dec 2024 22:52:23 +0000
Message-ID: <364378.patch.7a37ca4e6551@nixpkgs.nixlore.dev>
In-Reply-To: <364378@nixpkgs.nixlore.dev>
References: <364378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364378/commits/7a37ca4e6551b85c866f4ddeff1f12a892832dc6
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so they dont break eval/build when not needed.

neovim not building should not prevent the build of vim plugins that dont use neovim to run tests.

we now include "neovimRequireCheckHook" only when doCheck is enabled and
if the derivation has an nvimRequireCheckHook.
---
 pkgs/applications/editors/vim/plugins/vim-utils.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/vim-utils.nix b/pkgs/applications/editors/vim/plugins/vim-utils.nix
index d1f7bf3440e2..95b6085cda10 100644
--- a/pkgs/applications/editors/vim/plugins/vim-utils.nix
+++ b/pkgs/applications/editors/vim/plugins/vim-utils.nix
@@ -488,7 +488,7 @@ rec {
 
   toVimPlugin =
     drv:
-    drv.overrideAttrs (oldAttrs: {
+    drv.overrideAttrs (finalAttrs: oldAttrs: {
       name = "vimplugin-${oldAttrs.name}";
       # dont move the "doc" folder since vim expects it
       forceShare = [
@@ -506,11 +506,11 @@ rec {
 
       nativeCheckInputs =
         oldAttrs.nativeCheckInputs or [ ]
-        ++ lib.optionals (stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
-          vimCommandCheckHook
-          # many neovim plugins keep using buildVimPlugin
-          neovimRequireCheckHook
-        ];
+        ++ lib.optionals (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ([
+          vimCommandCheckHook ]
+        ++ lib.optional (finalAttrs.finalPackage ? nvimRequireCheck) neovimRequireCheckHook
+        )
+        ;
 
       passthru = (oldAttrs.passthru or { }) // {
         vimPlugin = true;
