From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] {vimPlugins.}teamtype: fix neovim 0.13.0 compatibility
Date: Wed, 09 Dec 2026 18:48:51 +0000
Message-ID: <599971.patch.4bf8cab91edb@nixpkgs.nixlore.dev>
In-Reply-To: <599971@nixpkgs.nixlore.dev>
References: <599971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599971/commits/4bf8cab91edb36be0e4eac419aa1c174befa62a9
X-GitHub-Login: MishowHD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209184851.par-s4Cu6ilw0px-ecJ7DwztGeEHlkg1vK0d2oM1rTU@z>

---
 .../vim/plugins/non-generated/teamtype/default.nix    |  3 +++
 pkgs/by-name/te/teamtype/package.nix                  | 11 +++++++++++
 2 files changed, 14 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/teamtype/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/teamtype/default.nix
index 7c29c2d21447..906754035887 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/teamtype/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/teamtype/default.nix
@@ -7,8 +7,11 @@ vimUtils.buildVimPlugin rec {
     pname
     version
     src
+    patches
     meta
     ;
 
   sourceRoot = "${src.name}/nvim-plugin";
+  # Patches are relative to the repository root
+  patchFlags = [ "-p2" ];
 }
diff --git a/pkgs/by-name/te/teamtype/package.nix b/pkgs/by-name/te/teamtype/package.nix
index dbcffe66bc11..20bab79d1ae7 100644
--- a/pkgs/by-name/te/teamtype/package.nix
+++ b/pkgs/by-name/te/teamtype/package.nix
@@ -1,5 +1,6 @@
 {
   fetchFromGitHub,
+  fetchpatch,
   lib,
   stdenv,
   rustPlatform,
@@ -23,6 +24,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-xuTE9h/4gswm136VeWgaQPqg8SXQSfJNOPY0KbH+7DU=";
   };
 
+  patches = [
+    # Support neovim 0.13 (vim.lsp.util._get_line_byte_from_position was removed)
+    # https://github.com/teamtype/teamtype/pull/671
+    (fetchpatch {
+      name = "support-neovim-0.13.patch";
+      url = "https://github.com/teamtype/teamtype/commit/243de392936882a89e6e1f9632e621ce06073ed2.patch";
+      hash = "sha256-DHIb2jKEh295wpjpr1Bpjvw/b/NYL+cJm8NmI0sZzLA=";
+    })
+  ];
+
   cargoHash = "sha256-18RE2NsEj5hV14n95c/WDOG951pFWZFYqgX22OH8aSo=";
 
   nativeBuildInputs = [
