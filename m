From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] vimPlugins: replace nvim-web-devicons deps with nativeCheckInputs
Date: Sun, 01 Dec 2024 16:41:23 +0000
Message-ID: <360800.patch.6af0ef23718e@nixpkgs.nixlore.dev>
In-Reply-To: <360800@nixpkgs.nixlore.dev>
References: <360800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360800/commits/6af0ef23718e72b659f7688b144f61997829ee94
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We dont want to bundle nvim-web-devicons with these because of
alternative plugins existing that can mock their require. Adding
nvim-web-devicons to run checkphase, though.
---
 pkgs/applications/editors/vim/plugins/overrides.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 1ab1f78cb42c..64182160f3c3 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -1584,7 +1584,8 @@ in
   };
 
   lightline-bufferline = super.lightline-bufferline.overrideAttrs {
-    dependencies = with self; [ nvim-web-devicons ];
+    # Requires web-devicons but mini.icons can mock them up
+    nativeCheckInputs = [ self.nvim-web-devicons ];
   };
 
   lir-nvim = super.lir-nvim.overrideAttrs {
@@ -2351,6 +2352,11 @@ in
     ];
   };
 
+  nvim-nonicons = super.nvim-nonicons.overrideAttrs {
+    # Requires web-devicons but mini.icons can mock them up
+    nativeCheckInputs = [ self.nvim-web-devicons ];
+  };
+
   nvim-nu = super.nvim-nu.overrideAttrs {
     dependencies = with self; [
       nvim-treesitter
