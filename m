From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vimPlugins.render-markdown-nvim: add nvim-treesitter dependency
Date: Sat, 21 Sep 2024 19:46:38 +0000
Message-ID: <343557.patch.0ed2854362b7@nixpkgs.nixlore.dev>
In-Reply-To: <343557@nixpkgs.nixlore.dev>
References: <343557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343557/commits/0ed2854362b7a593fa7c6ece69c12fde392b2a32
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/overrides.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 2bfda55a474d..51939763a911 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -1498,6 +1498,11 @@
     dependencies = with self; [ nvim-treesitter plenary-nvim ];
   };
 
+  render-markdown-nvim = super.render-markdown-nvim.overrideAttrs {
+    dependencies = with self; [ nvim-treesitter ];
+    nvimRequireCheck = "render-markdown";
+  };
+
   # needs  "http" and "json" treesitter grammars too
   rest-nvim = super.rest-nvim.overrideAttrs {
     dependencies = with self; [
