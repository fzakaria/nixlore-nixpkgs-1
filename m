From: "bpatel347" <bpatel347@gatech.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.neoconf-nvim: add dependencies
Date: Sat, 09 Nov 2024 03:24:42 +0000
Message-ID: <354673.patch.c4f452f621f6@nixpkgs.nixlore.dev>
In-Reply-To: <354673@nixpkgs.nixlore.dev>
References: <354673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354673/commits/c4f452f621f67accb4f96db70414499efcc243e7
X-GitHub-Login: bkp5190
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add smoke test for neoconf-nvim

Co-authored-by: Perchun Pak <github@perchun.it>
---
 pkgs/applications/editors/vim/plugins/overrides.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 2c677d1c250b..0c6a0c1091df 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -1532,6 +1532,13 @@ in
     dependencies = with self; [ ultisnips ];
   };
 
+  neoconf-nvim = super.neoconf-nvim.overrideAttrs {
+    dependencies = with self; [ nvim-lspconfig ];
+
+    doInstallCheck = true;
+    nvimRequireCheck = "neoconf";
+  };
+
   neogit = super.neogit.overrideAttrs {
     dependencies = with self; [ plenary-nvim ];
     nvimRequireCheck = "neogit";
