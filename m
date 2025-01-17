From: "Matthieu C." <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] neovim: enable autoconfigure by default
Date: Fri, 17 Jan 2025 22:14:24 +0000
Message-ID: <374653.patch.c4aa5081f908@nixpkgs.nixlore.dev>
In-Reply-To: <374653@nixpkgs.nixlore.dev>
References: <374653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374653/commits/c4aa5081f908f20263503c25a8d4d253f3239a67
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was disabled before. You can still disable by using neovim.overrideAttrs({  autoconfigure = false; }). See the documentation at
https://nixos.org/manual/nixpkgs/unstable/#neovim-custom-configuration
---
 pkgs/applications/editors/neovim/wrapper.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/neovim/wrapper.nix b/pkgs/applications/editors/neovim/wrapper.nix
index f8e5fc9ad1fd..4248f01ee800 100644
--- a/pkgs/applications/editors/neovim/wrapper.nix
+++ b/pkgs/applications/editors/neovim/wrapper.nix
@@ -23,7 +23,7 @@ let
     # certain plugins need a custom configuration (available in passthru.initLua)
     # to work with nix.
     # if true, the wrapper automatically appends those snippets when necessary
-    , autoconfigure ? false
+    , autoconfigure ? true
 
     # append to PATH runtime deps of plugins
     , autowrapRuntimeDeps ? false
