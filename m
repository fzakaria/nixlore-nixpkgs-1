From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] vimPlugins.nvim-metals: add plenary dependency and check
Date: Wed, 09 Oct 2024 03:43:33 +0000
Message-ID: <347398.patch.b84100283f3a@nixpkgs.nixlore.dev>
In-Reply-To: <347398@nixpkgs.nixlore.dev>
References: <347398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347398/commits/b84100283f3a307c1cec8e3b02c0995a031032ba
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/overrides.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index e8bacf559230..f4fbcf7c9f20 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -1553,7 +1553,9 @@ in
   };
 
   nvim-metals = super.nvim-metals.overrideAttrs {
+    dependencies = with self; [ plenary-nvim ];
     dontBuild = true;
+    nvimRequireCheck = "metals";
   };
 
   nvim-navbuddy = super.nvim-navbuddy.overrideAttrs {
