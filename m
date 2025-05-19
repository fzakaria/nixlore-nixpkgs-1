From: "Tom van Dijk" <18gatenmaker6@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] vimPlugins: don't use luaPackagePlugins by default
Date: Mon, 19 May 2025 12:20:21 +0000
Message-ID: <408700.patch.2e6fd95e59d3@nixpkgs.nixlore.dev>
In-Reply-To: <408700@nixpkgs.nixlore.dev>
References: <408700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408700/commits/2e6fd95e59d3b001550ea5cf1bc993f461523b0e
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/default.nix         | 6 +++++-
 .../editors/vim/plugins/luaPackagePlugins.nix             | 8 +++++---
 2 files changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/default.nix b/pkgs/applications/editors/vim/plugins/default.nix
index 729129901315..eb0a1eabaeb5 100644
--- a/pkgs/applications/editors/vim/plugins/default.nix
+++ b/pkgs/applications/editors/vim/plugins/default.nix
@@ -64,10 +64,14 @@ in
 lib.pipe initialPackages [
   (extends plugins)
   (extends cocPlugins)
-  (extends luaPackagePlugins)
   (extends nodePackagePlugins)
   (extends nonGeneratedPlugins)
   (extends overrides)
   (extends aliases)
+  # deprecated, but added last so it only adds them if they haven't been set
+  # before. If you get a warning, add the missing plugin to `vim-plugin-names`
+  #
+  # see https://github.com/NixOS/nixpkgs/issues/407318
+  (extends luaPackagePlugins)
   lib.makeExtensible
 ]
diff --git a/pkgs/applications/editors/vim/plugins/luaPackagePlugins.nix b/pkgs/applications/editors/vim/plugins/luaPackagePlugins.nix
index 8a94cc10b390..9b4c46a08028 100644
--- a/pkgs/applications/editors/vim/plugins/luaPackagePlugins.nix
+++ b/pkgs/applications/editors/vim/plugins/luaPackagePlugins.nix
@@ -41,7 +41,9 @@ let
 in
 lib.genAttrs luarocksPackageNames (
   name:
-  buildNeovimPlugin {
-    luaAttr = luaPackages.${name};
-  }
+  prev.${name} or (lib.warnOnInstantiate "Using neovim plugins through luarocks is deprecated"
+    (buildNeovimPlugin {
+      luaAttr = luaPackages.${name};
+    })
+  )
 )
