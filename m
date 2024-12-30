From: "uncenter" <47499684+uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] tree-sitter: use substitution and patches more appropriately
Date: Mon, 30 Dec 2024 03:53:34 +0000
Message-ID: <369292.patch.e33a761efdec@nixpkgs.nixlore.dev>
In-Reply-To: <369292@nixpkgs.nixlore.dev>
References: <369292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369292/commits/e33a761efdec0ff79cf5ae2d309c95c62fc72c12
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use substituteInPlace instead of fix-paths.patch to replace emcc path,
and use remove-web-interface.patch instead of lots of sed commands.
---
 .../tools/parsing/tree-sitter/default.nix     | 21 +++-------
 .../tools/parsing/tree-sitter/fix-paths.patch | 13 -------
 .../tree-sitter/remove-web-interface.patch    | 38 +++++++++++++++++++
 3 files changed, 43 insertions(+), 29 deletions(-)
 delete mode 100644 pkgs/development/tools/parsing/tree-sitter/fix-paths.patch
 create mode 100644 pkgs/development/tools/parsing/tree-sitter/remove-web-interface.patch

diff --git a/pkgs/development/tools/parsing/tree-sitter/default.nix b/pkgs/development/tools/parsing/tree-sitter/default.nix
index 70303f7b60df..a0618025a2ed 100644
--- a/pkgs/development/tools/parsing/tree-sitter/default.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/default.nix
@@ -175,26 +175,15 @@ rustPlatform.buildRustPackage {
     [ installShellFiles ];
   nativeBuildInputs = [ which ] ++ lib.optionals webUISupport [ emscripten ];
 
-  patches = lib.optionals webUISupport [
+  patches = lib.optionals (!webUISupport) [
     (substitute {
-      src = ./fix-paths.patch;
-      substitutions = [
-        "--subst-var-by"
-        "emcc"
-        "${emscripten}/bin/emcc"
-      ];
+      src = ./remove-web-interface.patch;
     })
   ];
 
-  postPatch = lib.optionalString (!webUISupport) ''
-    # remove web interface
-    sed -e '/pub mod playground/d' \
-        -i cli/src/lib.rs
-    sed -e 's/playground,//' \
-        -e 's/playground::serve(&grammar_path.*$/println!("ERROR: web-ui is not available in this nixpkgs build; enable the webUISupport"); std::process::exit(1);/' \
-        -i cli/src/main.rs
-    sed -e 's/playground::serve(.*$/println!("ERROR: web-ui is not available in this nixpkgs build; enable the webUISupport"); std::process::exit(1);/' \
-        -i cli/src/main.rs
+  postPatch = lib.optionalString webUISupport ''
+    substituteInPlace cli/loader/src/lib.rs \
+        --replace-fail 'let emcc_name = if cfg!(windows) { "emcc.bat" } else { "emcc" };' 'let emcc_name = "${lib.getExe' emscripten "emcc"}";'
   '';
 
   # Compile web assembly with emscripten. The --debug flag prevents us from
diff --git a/pkgs/development/tools/parsing/tree-sitter/fix-paths.patch b/pkgs/development/tools/parsing/tree-sitter/fix-paths.patch
deleted file mode 100644
index 478ccb45ff9b..000000000000
--- a/pkgs/development/tools/parsing/tree-sitter/fix-paths.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/cli/loader/src/lib.rs b/cli/loader/src/lib.rs
-index 4e3effed..74b4d3e3 100644
---- a/cli/loader/src/lib.rs
-+++ b/cli/loader/src/lib.rs
-@@ -969,7 +969,7 @@ impl Loader {
-         }
- 
-         let root_path = root_path.unwrap_or(src_path);
--        let emcc_name = if cfg!(windows) { "emcc.bat" } else { "emcc" };
-+        let emcc_name = if cfg!(windows) { "emcc.bat" } else { "@emcc@" };
- 
-         // Order of preference: emscripten > docker > podman > error
-         let source = if !force_docker && Command::new(emcc_name).output().is_ok() {
diff --git a/pkgs/development/tools/parsing/tree-sitter/remove-web-interface.patch b/pkgs/development/tools/parsing/tree-sitter/remove-web-interface.patch
new file mode 100644
index 000000000000..02b3d432a5e1
--- /dev/null
+++ b/pkgs/development/tools/parsing/tree-sitter/remove-web-interface.patch
@@ -0,0 +1,38 @@
+diff --git a/cli/src/lib.rs b/cli/src/lib.rs
+index 4a00747e..e17d253b 100644
+--- a/cli/src/lib.rs
++++ b/cli/src/lib.rs
+@@ -5,7 +5,6 @@ pub mod highlight;
+ pub mod init;
+ pub mod logger;
+ pub mod parse;
+-pub mod playground;
+ pub mod query;
+ pub mod query_testing;
+ pub mod tags;
+diff --git a/cli/src/main.rs b/cli/src/main.rs
+index 1758fada..4bc56cc2 100644
+--- a/cli/src/main.rs
++++ b/cli/src/main.rs
+@@ -23,7 +23,7 @@ use tree_sitter_cli::{
+     init::{generate_grammar_files, get_root_path, migrate_package_json, JsonConfigOpts},
+     logger,
+     parse::{self, ParseFileOptions, ParseOutput},
+-    playground, query, tags,
++    query, tags,
+     test::{self, TestOptions},
+     test_highlight, test_tags, util, wasm,
+ };
+@@ -1205,10 +1205,8 @@ impl Tags {
+ 
+ impl Playground {
+     fn run(self, current_dir: &Path) -> Result<()> {
+-        let open_in_browser = !self.quiet;
+-        let grammar_path = self.grammar_path.as_deref().map_or(current_dir, Path::new);
+-        playground::serve(grammar_path, open_in_browser)?;
+-        Ok(())
++        println!("ERROR: web-ui is not available in this nixpkgs build; enable the webUISupport");
++        std::process::exit(1);
+     }
+ }
+ 
