From: "Bruno BELANYI" <bruno@belanyi.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tree-sitter: 0.24.6 -> 0.25.1
Date: Tue, 04 Feb 2025 15:54:51 +0000
Message-ID: <379367.patch.5690ef052935@nixpkgs.nixlore.dev>
In-Reply-To: <379367@nixpkgs.nixlore.dev>
References: <379367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379367/commits/5690ef052935a730f064d6232dba74f78ce4226c
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/parsing/tree-sitter/default.nix     |  6 +++---
 .../tree-sitter/remove-web-interface.patch    | 19 ++++++++++---------
 2 files changed, 13 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/tools/parsing/tree-sitter/default.nix b/pkgs/development/tools/parsing/tree-sitter/default.nix
index b89c62871c02..a3cebcbed716 100644
--- a/pkgs/development/tools/parsing/tree-sitter/default.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/default.nix
@@ -28,8 +28,8 @@ let
   # 2) nix-build -A tree-sitter.updater.update-all-grammars
   # 3) Set GITHUB_TOKEN env variable to avoid api rate limit (Use a Personal Access Token from https://github.com/settings/tokens It does not need any permissions)
   # 4) run the ./result script that is output by that (it updates ./grammars)
-  version = "0.24.6";
-  hash = "sha256-L7F2/S22knqEdB2hxfqLe5Tcgk0WQqBdFQ7BvHFl4EI=";
+  version = "0.25.1";
+  hash = "sha256-xnUhiIeRxD4ZKMUQ6pNEetDqiFqiJsa57BRM2zqNFro=";
 
   src = fetchFromGitHub {
     owner = "tree-sitter";
@@ -171,7 +171,7 @@ rustPlatform.buildRustPackage {
   inherit src version;
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-wrMqeJxOj9Jp3luy6ir6UzNQClRglqP8pfoqWk+Ky+w=";
+  cargoHash = "sha256-YaXeApg0U97Bm+kBdFdmfnkgg9GBxxYdaDzgCVN2sbY=";
 
   buildInputs = [ installShellFiles ];
   nativeBuildInputs = [ which ] ++ lib.optionals webUISupport [ emscripten ];
diff --git a/pkgs/development/tools/parsing/tree-sitter/remove-web-interface.patch b/pkgs/development/tools/parsing/tree-sitter/remove-web-interface.patch
index 02b3d432a5e1..9f3504f33b53 100644
--- a/pkgs/development/tools/parsing/tree-sitter/remove-web-interface.patch
+++ b/pkgs/development/tools/parsing/tree-sitter/remove-web-interface.patch
@@ -2,8 +2,9 @@ diff --git a/cli/src/lib.rs b/cli/src/lib.rs
 index 4a00747e..e17d253b 100644
 --- a/cli/src/lib.rs
 +++ b/cli/src/lib.rs
-@@ -5,7 +5,6 @@ pub mod highlight;
+@@ -6,7 +6,6 @@ pub mod highlight;
  pub mod init;
+ pub mod input;
  pub mod logger;
  pub mod parse;
 -pub mod playground;
@@ -15,15 +16,15 @@ index 1758fada..4bc56cc2 100644
 --- a/cli/src/main.rs
 +++ b/cli/src/main.rs
 @@ -23,7 +23,7 @@ use tree_sitter_cli::{
-     init::{generate_grammar_files, get_root_path, migrate_package_json, JsonConfigOpts},
+     input::{get_input, get_tmp_source_file, CliInput},
      logger,
-     parse::{self, ParseFileOptions, ParseOutput},
--    playground, query, tags,
-+    query, tags,
-     test::{self, TestOptions},
-     test_highlight, test_tags, util, wasm,
- };
-@@ -1205,10 +1205,8 @@ impl Tags {
+     parse::{self, ParseDebugType, ParseFileOptions, ParseOutput, ParseTheme},
+-    playground, query,
++    query,
+     tags::{self, TagsOptions},
+     test::{self, TestOptions, TestStats},
+     test_highlight, test_tags, util, version, wasm,
+@@ -1614,10 +1614,8 @@ impl Tags {
  
  impl Playground {
      fn run(self, current_dir: &Path) -> Result<()> {
