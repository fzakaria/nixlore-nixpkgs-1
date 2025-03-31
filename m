From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.hurl-nvim: init at 2025-03-04
Date: Mon, 31 Mar 2025 06:48:32 +0000
Message-ID: <394819.patch.a6af279b61f0@nixpkgs.nixlore.dev>
In-Reply-To: <394819@nixpkgs.nixlore.dev>
References: <394819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394819/commits/a6af279b61f0c77e397b57eb57fffffb48121c03
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vim/plugins/generated.nix          | 13 +++++++++++++
 .../editors/vim/plugins/overrides.nix          | 18 ++++++++++++++++++
 .../editors/vim/plugins/vim-plugin-names       |  1 +
 3 files changed, 32 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index d52a00a63902..1b141015f993 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -5982,6 +5982,19 @@ final: prev:
     meta.hydraPlatforms = [ ];
   };
 
+  hurl-nvim = buildVimPlugin {
+    pname = "hurl.nvim";
+    version = "2025-03-04";
+    src = fetchFromGitHub {
+      owner = "jellydn";
+      repo = "hurl.nvim";
+      rev = "bf00b4ee56dc8026dd7cd068236fb2c01bb1e307";
+      sha256 = "1hw8sfx689j8fxwixfdia6rvfncb37j5y3g7f8kgqg1rd6vc3b0z";
+    };
+    meta.homepage = "https://github.com/jellydn/hurl.nvim/";
+    meta.hydraPlatforms = [ ];
+  };
+
   hydra-nvim = buildVimPlugin {
     pname = "hydra.nvim";
     version = "2025-03-28";
diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index e7446892a7d5..d6c20059be7f 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -1368,6 +1368,24 @@ in
     src = "${hurl.src}/contrib/vim";
   };
 
+  hurl-nvim = super.hurl-nvim.overrideAttrs {
+    dependencies = with self; [
+      nui-nvim
+      nvim-treesitter
+      plenary-nvim
+    ];
+
+    runtimeDeps = [
+      hurl
+    ];
+
+    nvimSkipModules = [
+      # attempt to index global '_HURL_GLOBAL_CONFIG' (a nil value)
+      "hurl.popup"
+      "hurl.split"
+    ];
+  };
+
   idris2-nvim = super.idris2-nvim.overrideAttrs {
     dependencies = with self; [
       nui-nvim
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 8f7c8c79fdab..515ab8e0210c 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -458,6 +458,7 @@ https://github.com/TheBlob42/houdini.nvim/,HEAD,
 https://github.com/lewis6991/hover.nvim/,HEAD,
 https://github.com/othree/html5.vim/,HEAD,
 https://github.com/julienvincent/hunk.nvim/,HEAD,
+https://github.com/jellydn/hurl.nvim/,HEAD,
 https://github.com/nvimtools/hydra.nvim/,HEAD,
 https://github.com/mboughaba/i3config.vim/,,
 https://github.com/cocopon/iceberg.vim/,,
