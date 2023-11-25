From: "Matthieu Coudron" <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] toVimPlugin: include neovim dependency only when necessary
Date: Sat, 25 Nov 2023 00:01:20 +0000
Message-ID: <269752.patch.4f97c3883dfb@nixpkgs.nixlore.dev>
In-Reply-To: <269752@nixpkgs.nixlore.dev>
References: <269752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269752/commits/4f97c3883dfb110166d059246f4eaf6b51896564
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

which should lower the number of rebuilds
---
 pkgs/applications/editors/vim/plugins/vim-utils.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/vim-utils.nix b/pkgs/applications/editors/vim/plugins/vim-utils.nix
index 7b023118f057..abded4db7fca 100644
--- a/pkgs/applications/editors/vim/plugins/vim-utils.nix
+++ b/pkgs/applications/editors/vim/plugins/vim-utils.nix
@@ -419,11 +419,11 @@ rec {
       forceShare = [ "man" "info" ];
 
       nativeBuildInputs = oldAttrs.nativeBuildInputs or []
-      ++ lib.optionals (stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
+      ++ lib.optionals (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ([
         vimCommandCheckHook vimGenDocHook
         # many neovim plugins keep using buildVimPlugin
-        neovimRequireCheckHook
-      ];
+
+      ] ++ lib.optional (oldAttrs ? nvimRequireCheck) neovimRequireCheckHook);
 
       passthru = (oldAttrs.passthru or {}) // {
         vimPlugin = true;
