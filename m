From: "Matthieu C." <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] neovim: enable autowrapRuntimeDeps by default
Date: Fri, 17 Jan 2025 22:14:25 +0000
Message-ID: <374653.patch.1d85984351e0@nixpkgs.nixlore.dev>
In-Reply-To: <374653@nixpkgs.nixlore.dev>
References: <374653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374653/commits/1d85984351e0c8952506a65cb276989c7248d120
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

like the autoconfigure setting, this represents a turning point in neovim plugins packaging and an additional way to avoid patching plugins.
For instance in markdown-preview-nvim, instead of patching paths like:

===
    super.markdown-preview-nvim.overrideAttrs {
      patches = [
        (substituteAll {
          src = ./markdown-preview-nvim/fix-node-paths.patch;
          node = "${nodejs}/bin/node";
        })
      ];
      postInstall = ''
        ln -s ${nodeDep}/node_modules $out/app
      '';

===
we could add the program in PATH.

You can still disable by using `neovim.overrideAttrs({  autowrapRuntimeDeps = false; })`.
See the documentation at https://nixos.org/manual/nixpkgs/unstable/#neovim-custom-configuration.
---
 pkgs/applications/editors/neovim/wrapper.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/neovim/wrapper.nix b/pkgs/applications/editors/neovim/wrapper.nix
index 4248f01ee800..47795ac8954b 100644
--- a/pkgs/applications/editors/neovim/wrapper.nix
+++ b/pkgs/applications/editors/neovim/wrapper.nix
@@ -26,7 +26,7 @@ let
     , autoconfigure ? true
 
     # append to PATH runtime deps of plugins
-    , autowrapRuntimeDeps ? false
+    , autowrapRuntimeDeps ? true
 
     # should contain all args but the binary. Can be either a string or list
     , wrapperArgs ? []
