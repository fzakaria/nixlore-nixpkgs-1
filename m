From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] nixpkgs-manual: add missing code block type
Date: Sun, 20 Apr 2025 18:26:16 +0000
Message-ID: <400369.patch.0ad4a479ffe7@nixpkgs.nixlore.dev>
In-Reply-To: <400369@nixpkgs.nixlore.dev>
References: <400369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400369/commits/0ad4a479ffe77d1e0868144154c1850b86ded6d9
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
index 531c38acdfa5..cc7634b33044 100644
--- a/doc/README.md
+++ b/doc/README.md
@@ -247,7 +247,7 @@ Keep examples as the last nested heading, and link to the examples wherever appl
 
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
index 71bc52b541dc..e424d7511e09 100644
--- a/doc/languages-frameworks/neovim.section.md
+++ b/doc/languages-frameworks/neovim.section.md
@@ -62,7 +62,7 @@ For instance, `sqlite-lua` needs `g:sqlite_clib_path` to be set to work. Nixpkgs
   generated Neovim configuration via its  `-u` argument, i.e. : `-u /nix/store/...generatedInit.lua`. This has side effects like preventing Neovim from reading your config in `$XDG_CONFIG_HOME` (see bullet 7 of [`:help startup`](https://neovim.io/doc/user/starting.html#_initialization) in Neovim). Disable it if you want to generate your own wrapper. You can still reuse while reusing the logic of the nixpkgs wrapper and access the generated config via `neovim.passthru.initRc`.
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
