From: "PerchunPak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] neovimUtils: make installing queries in treesitter grammars optional
Date: Fri, 27 Sep 2024 09:27:10 +0000
Message-ID: <344849.patch.2668d660b6ce@nixpkgs.nixlore.dev>
In-Reply-To: <344849@nixpkgs.nixlore.dev>
References: <344849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344849/commits/2668d660b6ce897f5322686a12ad2b7e8b3ac5c9
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../neovim/to-nvim-treesitter-grammar.sh      |  36 ++++++
 pkgs/applications/editors/neovim/utils.nix    |  72 +++++++-----
 .../vim/plugins/nvim-treesitter/overrides.nix | 111 +++++++++++++++---
 3 files changed, 172 insertions(+), 47 deletions(-)
 create mode 100644 pkgs/applications/editors/neovim/to-nvim-treesitter-grammar.sh

diff --git a/pkgs/applications/editors/neovim/to-nvim-treesitter-grammar.sh b/pkgs/applications/editors/neovim/to-nvim-treesitter-grammar.sh
new file mode 100644
index 000000000000..24e8428ef483
--- /dev/null
+++ b/pkgs/applications/editors/neovim/to-nvim-treesitter-grammar.sh
@@ -0,0 +1,36 @@
+echo "Sourcing to-nvim-treesitter-grammar.sh"
+
+toNvimTreesitterGrammar() {
+    echo "Executing toNvimTreesitterGrammar"
+
+    mkdir -p "$out/parser"
+    ln -s "$origGrammar/parser" "$out/parser/$grammarName.so"
+
+    if [ "$installQueries" != 1 ]; then
+        echo "Installing queries is disabled: installQueries=$installQueries"
+        return
+    fi
+
+    echo "Installing queries for $grammarName"
+
+    mkdir -p "$out/queries/$grammarName"
+    if [ -d "$origGrammar/queries/$grammarName" ]; then
+        echo "Moving queries from neovim queries dir"
+        for file in "$origGrammar/queries/$grammarName/"*; do
+            ln -s "$file" "$out/queries/$grammarName/$(basename "$file")"
+        done
+    else
+        if [ -d "$origGrammar/queries" ]; then
+            echo "Moving queries from standard queries dir"
+
+            for file in "$origGrammar/queries/"*; do
+                ln -s "$file" "$out/queries/$grammarName/$(basename "$file")"
+            done
+        else
+            echo "Missing queries for $grammarName"
+        fi
+    fi
+}
+
+echo "Using toNvimTreesitterGrammar"
+preDistPhases+=" toNvimTreesitterGrammar"
diff --git a/pkgs/applications/editors/neovim/utils.nix b/pkgs/applications/editors/neovim/utils.nix
index 9f0aa86de48c..255a943d2fdb 100644
--- a/pkgs/applications/editors/neovim/utils.nix
+++ b/pkgs/applications/editors/neovim/utils.nix
@@ -1,6 +1,9 @@
 { lib
+, stdenv
+, makeSetupHook
 , callPackage
 , vimUtils
+, vimPlugins
 , nodejs
 , neovim-unwrapped
 , bundlerEnv
@@ -8,7 +11,6 @@
 , lua
 , python3Packages
 , wrapNeovimUnstable
-, runCommand
 }:
 let
   inherit (vimUtils) toVimPlugin;
@@ -215,35 +217,49 @@ let
         (lib.removePrefix "tree-sitter-")
         (lib.replaceStrings [ "-" ] [ "_" ])
       ];
+
+      nvimGrammars = lib.mapAttrsToList (name: value: value.origGrammar) vimPlugins.nvim-treesitter.grammarPlugins;
+      isNvimGrammar = x: builtins.elem x nvimGrammars;
+
+      toNvimTreesitterGrammar = callPackage ({ }:
+        makeSetupHook {
+          name = "to-nvim-treesitter-grammar";
+        } ./to-nvim-treesitter-grammar.sh) {};
     in
 
-    toVimPlugin (runCommand "treesitter-grammar-${name}"
-      {
-        meta = {
-          platforms = lib.platforms.all;
-        } // grammar.meta;
-      }
-      ''
-        mkdir -p "$out/parser"
-        ln -s "${grammar}/parser" "$out/parser/${name}.so"
-
-        mkdir -p "$out/queries/${name}"
-        if [ -d "${grammar}/queries/${name}" ]; then
-          echo "moving queries from neovim queries dir"
-          for file in "${grammar}/queries/${name}"*; do
-            ln -s "$file" "$out/queries/${name}/$(basename "$file")"
-          done
-        else
-          if [ -d "${grammar}/queries" ]; then
-            echo "moving queries from standard queries dir"
-            for file in "${grammar}/queries/"*; do
-              ln -s "$file" "$out/queries/${name}/$(basename "$file")"
-            done
-          else
-            echo "missing queries for ${name}"
-          fi
-        fi
-      '');
+    (toVimPlugin (stdenv.mkDerivation {
+      name = "treesitter-grammar-${name}";
+
+      origGrammar = grammar;
+      grammarName = name;
+
+      # Queries for nvim-treesitter's (not just tree-sitter's) officially
+      # supported languages are bundled with nvim-treesitter
+      # Queries from repositories for such languages are incompatible
+      # with nvim's implementation of treesitter.
+      #
+      # We try our best effort to only include queries for niche languages
+      # (there are grammars for them in nixpkgs, but they're in
+      # `tree-sitter-grammars.tree-sitter-*`; `vimPlugins.nvim-treesitter-parsers.*`
+      # only includes officially supported languages)
+      #
+      # To use grammar for a niche language, users usually do:
+      #   packages.all.start = with final.vimPlugins; [
+      #     (pkgs.neovimUtils.grammarToPlugin pkgs.tree-sitter-grammars.tree-sitter-LANG)
+      #   ]
+      #
+      # See also https://github.com/NixOS/nixpkgs/pull/344849#issuecomment-2381447839
+      installQueries = !isNvimGrammar grammar;
+
+      dontUnpack = true;
+      __structuredAttrs = true;
+
+      nativeBuildInputs = [ toNvimTreesitterGrammar ];
+
+      meta = {
+        platforms = lib.platforms.all;
+      } // grammar.meta;
+    }));
 
   /*
     Fork of vimUtils.packDir that additionnally generates a propagated-build-inputs-file that
diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix
index 137d364e5472..066b42da411a 100644
--- a/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix
@@ -1,4 +1,4 @@
-{ lib, callPackage, tree-sitter, neovim, neovimUtils, runCommand }:
+{ lib, callPackage, tree-sitter, neovim, neovimUtils, runCommand, vimPlugins, tree-sitter-grammars }:
 
 self: super:
 
@@ -61,29 +61,102 @@ in
 
     grammarPlugins = lib.mapAttrs (_: grammarToPlugin) generatedDerivations;
 
-    tests.check-queries =
-      let
-        nvimWithAllGrammars = neovim.override {
-          configure.packages.all.start = [ withAllGrammars ];
-        };
-      in
-      runCommand "nvim-treesitter-check-queries"
-        {
-          nativeBuildInputs = [ nvimWithAllGrammars ];
-          CI = true;
-        }
+    tests = {
+      check-queries =
+        let
+          nvimWithAllGrammars = neovim.override {
+            configure.packages.all.start = [ withAllGrammars ];
+          };
+        in
+        runCommand "nvim-treesitter-check-queries"
+          {
+            nativeBuildInputs = [ nvimWithAllGrammars ];
+            CI = true;
+          }
+          ''
+            touch $out
+            export HOME=$(mktemp -d)
+            ln -s ${withAllGrammars}/CONTRIBUTING.md .
+
+            nvim --headless "+luafile ${withAllGrammars}/scripts/check-queries.lua" | tee log
+
+            if grep -q Warning log; then
+              echo "Error: warnings were emitted by the check"
+              exit 1
+            fi
+          '';
+
+      tree-sitter-queries-are-present-for-custom-grammars =
+        let
+          pluginsToCheck =
+            builtins.map
+            (grammar: grammarToPlugin grammar)
+            # true is here because there is `recurseForDerivations = true`
+            (lib.remove true
+              (lib.attrValues tree-sitter-grammars)
+            );
+        in
+        runCommand "nvim-treesitter-test-queries-are-present-for-custom-grammars"
+        { CI = true; }
+        ''
+          function check_grammar {
+            EXPECTED_FILES="$2/parser/$1.so `ls $2/queries/$1/*.scm`"
+
+            echo
+            echo expected files for $1:
+            echo $EXPECTED_FILES
+
+            # the derivation has only symlinks, and `find` doesn't count them as files
+            # so we cannot use `-type f`
+            for file in `find $2 -not -type d`; do
+              echo checking $file
+              # see https://stackoverflow.com/a/8063284
+              if ! echo "$EXPECTED_FILES" | grep -wqF "$file"; then
+                echo $file is unexpected, exiting
+                exit 1
+              fi
+            done
+          }
+
+          ${lib.concatLines
+            (lib.forEach
+              pluginsToCheck
+              (g: "check_grammar \"${g.grammarName}\" \"${g}\"")
+            )
+          }
+          touch $out
+        '';
+
+      no-queries-for-official-grammars =
+        let
+          pluginsToCheck =
+            # true is here because there is `recurseForDerivations = true`
+            (lib.remove true
+              (lib.attrValues vimPlugins.nvim-treesitter-parsers)
+            );
+        in
+        runCommand "nvim-treesitter-test-no-queries-for-official-grammars"
+        { CI = true; }
         ''
           touch $out
-          export HOME=$(mktemp -d)
-          ln -s ${withAllGrammars}/CONTRIBUTING.md .
 
-          nvim --headless "+luafile ${withAllGrammars}/scripts/check-queries.lua" | tee log
+          function check_grammar {
+            echo checking $1...
+            if [ -d $2/queries ]; then
+              echo Queries dir exists in $1
+              echo This is unexpected, see https://github.com/NixOS/nixpkgs/pull/344849#issuecomment-2381447839
+              exit 1
+            fi
+          }
 
-          if grep -q Warning log; then
-            echo "Error: warnings were emitted by the check"
-            exit 1
-          fi
+          ${lib.concatLines
+            (lib.forEach
+              pluginsToCheck
+              (g: "check_grammar \"${g.grammarName}\" \"${g}\"")
+            )
+          }
         '';
+    };
   };
 
   meta = with lib; (super.nvim-treesitter.meta or { }) // {
