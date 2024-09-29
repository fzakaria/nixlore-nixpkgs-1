From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovimUtils: make installing queries in treesitter grammars optional
Date: Sun, 29 Sep 2024 23:26:23 +0000
Message-ID: <344849.c2381649943@nixpkgs.nixlore.dev>
In-Reply-To: <344849@nixpkgs.nixlore.dev>
References: <344849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344849#issuecomment-2381649943
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the explanation, it helped me understand the situation a lot better! 

So first, comparing the available nvim-treesitter grammars and tree-sitter-grammars,

```nix
nix-repl> builtins.attrNames pkgs.vimPlugins.nvim-treesitter-parsers
[ "ada" "agda" "angular" "apex" "arduino" "asm" "astro" "authzed" "awk" "bash" "bass" "beancount" "bibtex" "bicep" "bitbake" "blueprint" "bp" "c" "c_sharp" "cairo" "capnp" "chatito" "clojure" "cmake" "comment" "commonlisp" "cooklang" "corn" "cpon" "cpp" "css" "csv" "cuda" "cue" "d" "dart" "devicetree" "dhall" "diff" "disassembly" "djot" "dockerfile" "dot" "doxygen" "dtd" "earthfile" "ebnf" "editorconfig" "eds" "eex" "elixir" "elm" "elsa" "elvish" "embedded_template" "erlang" "facility" "faust" "fennel" "fidl" "firrtl" "fish" "foam" "forth" "fortran" "fsh" "func" "fusion" "gap" "gaptst" "gdscript" "gdshader" "git_config" "git_rebase" "gitattributes" "gitcommit" "gitignore" "gleam" "glimmer" "glimmer_javascript" "glimmer_typescript" "glsl" "gn" "gnuplot" "go" "goctl" "godot_resource" "gomod" "gosum" "gotmpl" "gowork" "gpg" "graphql" "groovy" "gstlaunch" "hack" "hare" "haskell" "haskell_persistent" "hcl" "heex" "helm" "hjson" "hlsl" "hlsplaylist" "hocon" "hoon" "html" "htmldjango" "http" "hurl" "hyprlang" "idl" "ini" "inko" "ispc" "janet_simple" "java" "javascript" "jq" "jsdoc" "json" "json5" "jsonc" "jsonnet" "julia" "just" "kconfig" "kdl" "kotlin" "koto" "kusto" "lalrpop" "latex" "ledger" "leo" "linkerscript" "liquid" "liquidsoap" "llvm" "lua" "luadoc" "luap" "luau" "m68k" "make" "markdown" "markdown_inline" "matlab" "menhir" "mermaid" "meson" "mlir" "muttrc" "nasm" "nginx" "nickel" "nim" "nim_format_string" "ninja" "nix" "norg" "nqc" "objc" "objdump" "ocaml" "ocaml_interface" "ocamllex" "odin" "org" "pascal" "passwd" "pem" "perl" "php" "php_only" "phpdoc" "pioasm" "po" "pod" "poe_filter" "pony" "powershell" "printf" "prisma" "problog" "prolog" "promql" "properties" "proto" "prql" "psv" "pug" "puppet" "purescript" "pymanifest" "python" "ql" "qmldir" "qmljs" "query" "r" "racket" "ralph" "rasi" "rbs" "re2c" "readline" "regex" "rego" "requirements" "rescript" "rnoweb" "robot" "robots" "roc" "ron" "rst" "ruby" "rust" "scala" "scfg" "scheme" "scss" "sflog" "slang" "slint" "smali" "smithy" "snakemake" "solidity" "soql" "sosl" "sourcepawn" "sparql" "sql" "squirrel" "ssh_config" "starlark" "strace" "styled" "supercollider" "surface" "svelte" "swift" "sxhkdrc" "systemtap" "systemverilog" "t32" "tablegen" "tact" "tcl" "teal" "templ" "terraform" "textproto" "thrift" "tiger" "tlaplus" "tmux" "todotxt" "toml" "tsv" "tsx" "turtle" "twig" "typescript" "typespec" "typoscript" "typst" "udev" "ungrammar" "unison" "usd" "uxntal" "v" "vala" "vento" "verilog" "vhdl" "vhs" "vim" "vimdoc" "vrl" "vue" "wgsl" "wgsl_bevy" "wing" "wit" "xcompose" "xml" "yaml" "yang" "yuck" "zathurarc" "zig" ]

nix-repl> builtins.attrNames pkgs.tree-sitter-grammars
[ "recurseForDerivations" "tree-sitter-bash" "tree-sitter-beancount" "tree-sitter-bibtex" "tree-sitter-bitbake" "tree-sitter-bqn" "tree-sitter-c" "tree-sitter-c-sharp" "tree-sitter-clojure" "tree-sitter-cmake" "tree-sitter-comment" "tree-sitter-commonlisp" "tree-sitter-cpp" "tree-sitter-css" "tree-sitter-cuda" "tree-sitter-cue" "tree-sitter-dart" "tree-sitter-devicetree" "tree-sitter-dockerfile" "tree-sitter-dot" "tree-sitter-earthfile" "tree-sitter-eex" "tree-sitter-elisp" "tree-sitter-elixir" "tree-sitter-elm" "tree-sitter-embedded-template" "tree-sitter-erlang" "tree-sitter-fennel" "tree-sitter-fish" "tree-sitter-fortran" "tree-sitter-gdscript" "tree-sitter-gleam" "tree-sitter-glimmer" "tree-sitter-glsl" "tree-sitter-go" "tree-sitter-godot-resource" "tree-sitter-gomod" "tree-sitter-gowork" "tree-sitter-graphql" "tree-sitter-haskell" "tree-sitter-hcl" "tree-sitter-heex" "tree-sitter-hjson" "tree-sitter-html" "tree-sitter-http" "tree-sitter-janet-simple" "tree-sitter-java" "tree-sitter-javascript" "tree-sitter-jsdoc" "tree-sitter-json" "tree-sitter-json5" "tree-sitter-jsonnet" "tree-sitter-julia" "tree-sitter-just" "tree-sitter-koka" "tree-sitter-kotlin" "tree-sitter-latex" "tree-sitter-ledger" "tree-sitter-llvm" "tree-sitter-lua" "tree-sitter-make" "tree-sitter-markdown" "tree-sitter-markdown-inline" "tree-sitter-nickel" "tree-sitter-nix" "tree-sitter-norg" "tree-sitter-norg-meta" "tree-sitter-nu" "tree-sitter-ocaml" "tree-sitter-ocaml-interface" "tree-sitter-org-nvim" "tree-sitter-perl" "tree-sitter-pgn" "tree-sitter-php" "tree-sitter-pioasm" "tree-sitter-prisma" "tree-sitter-proto" "tree-sitter-pug" "tree-sitter-python" "tree-sitter-ql" "tree-sitter-ql-dbscheme" "tree-sitter-query" "tree-sitter-r" "tree-sitter-regex" "tree-sitter-rego" "tree-sitter-rst" "tree-sitter-ruby" "tree-sitter-rust" "tree-sitter-scala" "tree-sitter-scheme" "tree-sitter-scss" "tree-sitter-smithy" "tree-sitter-solidity" "tree-sitter-sparql" "tree-sitter-sql" "tree-sitter-supercollider" "tree-sitter-surface" "tree-sitter-svelte" "tree-sitter-talon" "tree-sitter-templ" "tree-sitter-tiger" "tree-sitter-tlaplus" "tree-sitter-toml" "tree-sitter-tsq" "tree-sitter-tsx" "tree-sitter-turtle" "tree-sitter-typescript" "tree-sitter-typst" "tree-sitter-uiua" "tree-sitter-verilog" "tree-sitter-vim" "tree-sitter-vue" "tree-sitter-wgsl" "tree-sitter-wing" "tree-sitter-yaml" "tree-sitter-yang" "tree-sitter-zig" ]
```

in nvim-treesitter but not tree-sitter:
```
ada, agda, angular, apex, arduino, asm, astro, authzed, awk, bass, bicep, blueprint, bp, cairo, capnp, chatito, cooklang, corn, cpon, csv, d, dhall, diff, disassembly, djot, doxygen, dtd, ebnf, editorconfig, eds, elsa, elvish, facility, faust, fidl, firrtl, foam, forth, fsh, func, fusion, gap, gaptst, gdshader, git_config, git_rebase, gitattributes, gitcommit, gitignore, glimmer_javascript, glimmer_typescript, gn, gnuplot, goctl, gosum, gotmpl, gpg, groovy, gstlaunch, hack, hare, haskell_persistent, helm, hlsl, hlsplaylist, hocon, hoon, htmldjango, hurl, hyprlang, idl, ini, inko, ispc, jq, jsonc, kconfig, kdl, koto, kusto, lalrpop, leo, linkerscript, liquid, liquidsoap, luadoc, luap, luau, m68k, matlab, menhir, mermaid, meson, mlir, muttrc, nasm, nginx, nim, nim_format_string, ninja, nqc, objc, objdump, ocamllex, odin, org, pascal, passwd, pem, php_only, phpdoc, po, pod, poe_filter, pony, powershell, printf, problog, prolog, promql, properties, prql, psv, puppet, purescript, pymanifest, qmldir, qmljs, racket, ralph, rasi, rbs, re2c, readline, requirements, rescript, rnoweb, robot, robots, roc, ron, scfg, sflog, slang, slint, smali, snakemake, soql, sosl, sourcepawn, squirrel, ssh_config, starlark, strace, styled, swift, sxhkdrc, systemtap, systemverilog, t32, tablegen, tact, tcl, teal, terraform, textproto, thrift, tmux, todotxt, tsv, twig, typespec, typoscript, udev, ungrammar, unison, usd, uxntal, v, vala, vento, vhdl, vhs, vimdoc, vrl, wgsl_bevy, wit, xcompose, xml, yuck, zathurarc
```

in tree-sitter but not nvim-treesitter:
```
bqn, elisp, koka, norg_meta, nu, org_nvim, pgn, ql_dbscheme, talon, tsq, uiua
```

why are there so many more grammars in `vimPlugins.nvim-treesitter-parsers` but not `tree-sitter-grammars`? Shouldn't every nvim-treesitter grammar also be a treesitter-grammar (but possibly not the other way around)?
Is it just that [pkgs/development/tools/parsing/tree-sitter/update.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/parsing/tree-sitter/update.nix) is not up-to-date with all the treesitter grammars?

> For niche languages, custom tree-sitter grammars are available. They are not listed in nvim-treesitter's list of grammars and thus in Nixpkgs they are available in `tree-sitter-grammars.tree-sitter-*`. This is why user has to call `grammarToPlugin` on those (the function makes a vim plugin from provided grammar).

So the "niche" languages are the 11 listed above in tree-sitter but not nvim-treesitter. Thus nvim-treesitter doesn't provide queries for them, and as best-effort we should try to use the grammar's existing queries. My understanding is the nvim-treesitter-parsers are also generated by running `grammarToPlugin` on a [pinned list](https://github.com/NixOS/nixpkgs/blob/4e0c36e4dd53f35d5a6385bdae88895ec5832f70/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix) of grammars, and the repositories are the same as tree-sitter-grammars (not necessarily, but it seems there's  a canonical grammar for each language). So the distinction between a "niche" language and "supported" language is whether nvim-treesitter [queries](https://github.com/nvim-treesitter/nvim-treesitter/tree/master/queries) exist for it.

https://github.com/NixOS/nixpkgs/blob/4e0c36e4dd53f35d5a6385bdae88895ec5832f70/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix#L62

> I would set installQueries to true for every custom grammar, but I am afraid it is a breaking change that fixes niche use-case. As we saw, it breaks many grammars, and the fact that queries are not installed didn't disturb anyone for years.

It only changes the 11 that don't have queries right? Users of those languages wouldn't get _any_ treesitter support otherwise (as far as I'm aware) so it's probably ok to change the behavior here. And it won't break mainstream languages like `nix` since they have nvim-treesitter queries already. Up to you though.

> I reference `nu` here, only because it's queries were copied to `queries/nu/nu/` instead `queries/nu/` (https://github.com/NixOS/nixpkgs/pull/321550#issuecomment-2283363308). It was a one character bug

On top of this `nu` is a niche language. Is this bug fixed in this PR? It would help to see the diff, since I don't immediately see what character in `toNvimTreesitterGrammar` changed that fixes this issue.

> I am afraid I don't really know how to add a test here. Though I will think about this next time I will have some time for the PR

https://github.com/NixOS/nixpkgs/blob/89ad281d32e612c7dbba7893b2e713240c53aa9d/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix#L64-L87

Is it possible to just add more grammars to the existing `tests.check-queries`? nvim-treesitter's [check-queries.lua](https://github.com/nvim-treesitter/nvim-treesitter/blob/master/scripts/check-queries.lua) doesn't seem to depend on any nvim-treesitter specific things. Otherwise I agree this is not blocking for this PR.

P.S. I realize the reason my configuration wasn't affected by https://github.com/NixOS/nixpkgs/pull/321550  is I'm still using [collate](https://github.com/stephen-huan/nixos-config/blob/ade5f2adf61c6178a6d535ce1c79af6ca0dbfa6c/home/neovim/plugins.nix#L5-L19) which doesn't copy queries.
