From: "lucasbclarke" <lucasbaileyclarke@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] vimPlugins.nvim-dap-repl-highlights: init at 0-unstable-2025-10-07
Date: Thu, 10 Dec 2026 19:36:51 +0000
Message-ID: <600468.patch.8cfa0fb4d74e@nixpkgs.nixlore.dev>
In-Reply-To: <600468@nixpkgs.nixlore.dev>
References: <600468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600468/commits/8cfa0fb4d74e7bab282f692cfbbd160e1ed86325
X-GitHub-Login: lucasbclarke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/editors/vim/plugins/generated.nix | 14 ++++++++++++++
 .../applications/editors/vim/plugins/overrides.nix | 13 +++++++++++++
 .../editors/vim/plugins/vim-plugin-names           |  1 +
 3 files changed, 28 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index ed882129eb89..2e3907c212db 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -12966,6 +12966,20 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  nvim-dap-repl-highlights = buildVimPlugin {
+    pname = "nvim-dap-repl-highlights";
+    version = "0-unstable-2025-10-07";
+    src = fetchFromGitHub {
+      owner = "LiadOz";
+      repo = "nvim-dap-repl-highlights";
+      rev = "f31deba47fe3ee6ff8d2f13d9dbd06b2d1ae06b5";
+      hash = "sha256-1QjmDy4v1AvNs5F4V8C3Lu7CVQH+uOV8gU855oz2IjY=";
+    };
+    meta.homepage = "https://github.com/LiadOz/nvim-dap-repl-highlights/";
+    meta.license = unfree;
+    meta.hydraPlatforms = [ ];
+  };
+
   nvim-dap-rr = buildVimPlugin {
     pname = "nvim-dap-rr";
     version = "0.1.1-unstable-2025-03-20";
diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 254f7292d54c..78371bd711d1 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -3362,6 +3362,19 @@ assertNoAdditions {
     dependencies = [ self.nvim-dap ];
   };
 
+  nvim-dap-repl-highlights = super.nvim-dap-repl-highlights.overrideAttrs {
+    dependencies = with self; [
+      nvim-dap
+      nvim-treesitter
+    ];
+    buildPhase = ''
+      runHook preBuild
+      mkdir -p parser
+      $CC -shared -fPIC -O2 -I src src/parser.c -o parser/dap_repl.so
+      runHook postBuild
+    '';
+  };
+
   nvim-dap-rr = super.nvim-dap-rr.overrideAttrs {
     dependencies = [ self.nvim-dap ];
   };
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index d0177f90a8c7..d9af09a8281d 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -924,6 +924,7 @@ https://github.com/leoluz/nvim-dap-go/,,
 https://github.com/julianolf/nvim-dap-lldb/,,
 https://codeberg.org/mfussenegger/nvim-dap-python/,,
 https://github.com/rinx/nvim-dap-rego/,,
+https://github.com/LiadOz/nvim-dap-repl-highlights/,,
 https://github.com/jonboh/nvim-dap-rr/,,
 https://github.com/suketa/nvim-dap-ruby/,,
 https://github.com/rcarriga/nvim-dap-ui/,,
