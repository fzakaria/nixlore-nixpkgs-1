From: "Gabe Dunn" <gabe@sent.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.moveline-nvim: init at 2023.06.06
Date: Fri, 26 Jul 2024 17:38:27 +0000
Message-ID: <330224.patch.f6be3f0973d3@nixpkgs.nixlore.dev>
In-Reply-To: <330224@nixpkgs.nixlore.dev>
References: <330224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330224/commits/f6be3f0973d3ee0ff73c830adb71d8fedaa9a770
X-GitHub-Login: redxtech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vim/plugins/overrides.nix         | 28 +++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 3355db3b54f2..66b2682c3c86 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -1083,6 +1083,34 @@
     meta.homepage = "https://github.com/jose-elias-alvarez/minsnip.nvim/";
   };
 
+  moveline-nvim = let
+    version = "2024-07-25";
+    src = fetchFromGitHub {
+      owner = "willothy";
+      repo = "moveline.nvim";
+      rev = "9f67f4b9e752a87eea8205f0279f261a16c733d8";
+      sha256 = "sha256-B4t5+Q4Urx5bGm8glNpYkHhpp/rAhz+lDd2EpWFUYoY=";
+    };
+    moveline-lib = rustPlatform.buildRustPackage {
+      inherit src version;
+      pname = "moveline-lib";
+      cargoHash = "sha256-e9QB4Rfm+tFNrLAHN/nYUQ5PiTET8knQQIQkMH3UFkU=";
+    };
+  in buildVimPlugin {
+    inherit src version;
+    pname = "moveline-nvim";
+    preInstall = ''
+      mkdir -p lua
+      ln -s ${moveline-lib}/lib/libmoveline.so lua/moveline.so
+    '';
+    meta = {
+      description = "Neovim plugin for moving lines up and down";
+      homepage = "https://github.com/willothy/moveline.nvim";
+      license = lib.licenses.mit;
+      maintainers = with lib.maintainers; [ redxtech ];
+    };
+  };
+
   multicursors-nvim = super.multicursors-nvim.overrideAttrs {
     dependencies = with self; [ nvim-treesitter hydra-nvim ];
   };
