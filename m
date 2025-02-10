From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.lsp_lines-nvim: proper 3.0.0 update
Date: Mon, 10 Feb 2025 18:55:02 +0000
Message-ID: <380969.patch.a1f5da8fc3a0@nixpkgs.nixlore.dev>
In-Reply-To: <380969@nixpkgs.nixlore.dev>
References: <380969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380969/commits/a1f5da8fc3a0ccc2b4617198d05563316f9d9ee8
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vim/plugins/non-generated/lsp_lines-nvim/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/lsp_lines-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/lsp_lines-nvim/default.nix
index 67d16f368e40..72d9495af2d2 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/lsp_lines-nvim/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/lsp_lines-nvim/default.nix
@@ -4,15 +4,18 @@
   fetchFromSourcehut,
   nix-update-script,
 }:
+let
+  version = "3.0.0";
+in
 vimUtils.buildVimPlugin {
   pname = "lsp_lines.nvim";
-  version = "3.0.0";
+  inherit version;
 
   src = fetchFromSourcehut {
     owner = "~whynothugo";
     repo = "lsp_lines.nvim";
-    rev = "a92c755f182b89ea91bd8a6a2227208026f27b4d";
-    hash = "sha256-jHiIZemneQACTDYZXBJqX2/PRTBoxq403ILvt1Ej1ZM=";
+    rev = "v${version}";
+    hash = "sha256-QsvmPOer7JgO7Y+N/iaNJD7Kmy69gnlV4CeyaQesNvA=";
   };
 
   passthru.updateScript = nix-update-script { };
