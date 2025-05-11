From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] nixpkgs-manual: add missing code block type
Date: Sun, 11 May 2025 19:48:44 +0000
Message-ID: <406256.patch.92c9482ba46c@nixpkgs.nixlore.dev>
In-Reply-To: <406256@nixpkgs.nixlore.dev>
References: <406256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406256/commits/92c9482ba46c2fdd8c2ef70a17e97029e6e0e7e1
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/README.md                               | 2 +-
 doc/languages-frameworks/cuelang.section.md | 2 +-
 doc/languages-frameworks/neovim.section.md  | 7 +++++--
 3 files changed, 7 insertions(+), 4 deletions(-)

diff --git a/doc/README.md b/doc/README.md
index 029db7eabc7f..0f04191ebe0b 100644
--- a/doc/README.md
+++ b/doc/README.md
@@ -267,7 +267,7 @@ Keep examples as the last nested heading, and link to the examples wherever appl
 
 The purpose of this convention is to provide a familiar structure for navigating the manual, so any reader can expect to find content related to inputs in an "inputs" heading, examples in an "examples" heading, and so on.
 An example:
-```
+```markdown
 ## buildImage
 
 Some explanation about the function here.
diff --git a/doc/languages-frameworks/cuelang.section.md b/doc/languages-frameworks/cuelang.section.md
index bbef29ee78a8..fe0399aa6097 100644
--- a/doc/languages-frameworks/cuelang.section.md
+++ b/doc/languages-frameworks/cuelang.section.md
@@ -66,7 +66,7 @@ The result is a script that will validate the file you pass as the first argumen
 It can be any format that `cue vet` supports, i.e. YAML or JSON for example.
 
 Here is an example, named `example.json`, given the following JSON:
-```
+```json
 { "field1": "abc" }
 ```
 
diff --git a/doc/languages-frameworks/neovim.section.md b/doc/languages-frameworks/neovim.section.md
index b8a7e259a2bb..1d1149f0d7f5 100644
--- a/doc/languages-frameworks/neovim.section.md
+++ b/doc/languages-frameworks/neovim.section.md
@@ -62,7 +62,7 @@ For instance, `sqlite-lua` needs `g:sqlite_clib_path` to be set to work. Nixpkgs
   generated Neovim configuration via the `$VIMINIT` environment variable, i.e. : `export VIMINIT='lua dofile("/nix/store/…-init.lua")'`. This has side effects like preventing Neovim from sourcing your `init.lua` in `$XDG_CONFIG_HOME/nvim` (see bullet 7 of [`:help startup`](https://neovim.io/doc/user/starting.html#startup) in Neovim). Disable it if you want to generate your own wrapper. You can still reuse the generated vimscript init code via `neovim.passthru.initRc`.
 - `plugins`: A list of plugins to add to the wrapper.
 
-```
+```nix
 wrapNeovimUnstable neovim-unwrapped {
   autoconfigure = true;
   autowrapRuntimeDeps = true;
@@ -82,7 +82,10 @@ wrapNeovimUnstable neovim-unwrapped {
         map <Leader>$ <Cmd>Obsession<CR>
       '';
     }
-    (nvim-treesitter.withPlugins (p: [ p.nix p.python ]))
+    (nvim-treesitter.withPlugins (p: [
+      p.nix
+      p.python
+    ]))
     hex-nvim
   ];
 }
