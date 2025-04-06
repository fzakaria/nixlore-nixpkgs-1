From: "Thales Menato" <8753631+thamenato@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] add: neovim-trunk dependencies
Date: Sun, 06 Apr 2025 18:30:15 +0000
Message-ID: <396621.patch.6b993d36a134@nixpkgs.nixlore.dev>
In-Reply-To: <396621@nixpkgs.nixlore.dev>
References: <396621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396621/commits/6b993d36a1346c430625c1c337695f32d374ff42
X-GitHub-Login: thamenato
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/overrides.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 151ac986e3b6..eabab9545296 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -2153,6 +2153,13 @@ in
     ];
   };
 
+  neovim-trunk = super.neovim-trunk.overrideAttrs {
+    dependencies = with self; [
+      plenary-nvim
+      telescope-nvim
+    ];
+  };
+
   nlsp-settings-nvim = super.nlsp-settings-nvim.overrideAttrs {
     dependencies = [ self.nvim-lspconfig ];
   };
