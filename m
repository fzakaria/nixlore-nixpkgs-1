From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.headlines-nvim: add nvim-treesitter dependency
Date: Thu, 28 Mar 2024 13:02:12 +0000
Message-ID: <299752.patch.e8749014878b@nixpkgs.nixlore.dev>
In-Reply-To: <299752@nixpkgs.nixlore.dev>
References: <299752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299752/commits/e8749014878bb55153a17235dd948f5671978f5f
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/overrides.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 21967ce5d2f6..d744c6f09ceb 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -688,6 +688,10 @@
     dependencies = with self; [ nvim-treesitter ];
   };
 
+  headlines-nvim = super.headlines-nvim.overrideAttrs {
+    dependencies = [ self.nvim-treesitter ];
+  };
+
   hex-nvim = super.hex-nvim.overrideAttrs {
     postPatch = ''
       substituteInPlace lua/hex.lua --replace xxd ${xxd}/bin/xxd
