From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crystal: add interpreter support
Date: Fri, 27 Jun 2025 09:41:20 +0000
Message-ID: <380842.r2965694505@nixpkgs.nixlore.dev>
In-Reply-To: <380842@nixpkgs.nixlore.dev>
References: <380842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380842#pullrequestreview-2965694505
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR causes mass rebuilds. I focused nixpkgs-review on some specific packages. (Note: --package-regex didn't work as intended.)
I'm not sure about the mint error.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 380842 --package ameba-ls --package crystalline --package ameba --package mint --package-regex crystal_.*`
Commit: `8baa7bcdc911c7c7cb5b97404ef071de1e1d3de7`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- mint

  :white_check_mark: 3 packages built:

- ameba
- ameba-ls
- crystalline

---

Error logs: `x86_64-linux`

mint
<pre>[0x11053db] *Mint::TypeChecker#check<Mint::Ast::Component>:Mint::TypeChecker::Type +6395 in /build/source/.crystal/crystal-run-spec.tmp
[0x11250e1] *Mint::TypeChecker#resolve<Mint::Ast::Component>:(Mint::TypeChecker::Record | Mint::TypeChecker::Type | Mint::TypeChecker::Variable) +1921 in /build/source/.crystal/crystal-run-spec.tmp
[0x113e5a6] *Mint::TypeChecker#check<Mint::Ast>:Mint::TypeChecker::Type +198 in /build/source/.crystal/crystal-run-spec.tmp
[0x113e4d6] *Mint::TypeChecker#check:Mint::TypeChecker::Artifacts +22 in /build/source/.crystal/crystal-run-spec.tmp
[0x10d0aae] *Mint::TypeChecker::check<Mint::Ast>:Mint::TypeChecker::Artifacts +14 in /build/source/.crystal/crystal-run-spec.tmp
[0xa03c13] ~procProc(Nil) +275 in /build/source/.crystal/crystal-run-spec.tmp
[0xc3ec0c] *Spec::Example#internal_run<Time::Span, Proc(Nil)>:(Array(Spec::Result) | Nil) +268 in /build/source/.crystal/crystal-run-spec.tmp
[0xc3ead0] *Spec::Example#run:Nil +1968 in /build/source/.crystal/crystal-run-spec.tmp
[0xbd32a8] *Spec::RootContext +136 in /build/source/.crystal/crystal-run-spec.tmp
[0xbd3213] *Spec::RootContext#run:Nil +19 in /build/source/.crystal/crystal-run-spec.tmp
[0xba23dd] *Spec::CLI#execute_examples:Nil +45 in /build/source/.crystal/crystal-run-spec.tmp
[0x9a802f] ~procProc(Int32, (Exception | Nil), Nil) +95 in /build/source/.crystal/crystal-run-spec.tmp
[0xb6b14d] *Crystal::AtExitHandlers::run<Int32, (Exception+ | Nil)>:Int32 +541 in /build/source/.crystal/crystal-run-spec.tmp
[0xb08453] *Crystal::exit<Int32, (Exception+ | Nil)>:Int32 +35 in /build/source/.crystal/crystal-run-spec.tmp
[0xb0839e] *Crystal::main<Int32, Pointer(Pointer(UInt8))>:Int32 +110 in /build/source/.crystal/crystal-run-spec.tmp
[0x960eeb] main +27 in /build/source/.crystal/crystal-run-spec.tmp
[0x7ffff722a4d8] ?? +140737339630808 in /nix/store/q4wq65gl3r8fy746v9bbwgx4gzn0r2kl-glibc-2.40-66/lib/libc.so.6
[0x7ffff722a59b] __libc_start_main +139 in /nix/store/q4wq65gl3r8fy746v9bbwgx4gzn0r2kl-glibc-2.40-66/lib/libc.so.6
[0x945b85] _start +37 in /build/source/.crystal/crystal-run-spec.tmp
[0x0] ???</pre>

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- ameba
- ameba-ls
- crystalline
- mint

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- mint

  :white_check_mark: 3 packages built:

- ameba
- ameba-ls
- crystalline

---

Error logs: `x86_64-darwin`

mint
<pre>[0x10f735dd6] *Pointer(Mint::TerminalSnippet::Line)@Pointer(T)::malloc<Int32>:Pointer(Mint::TerminalSnippet::Line) +118 in /private/tmp/nix-build-mint-0.24.1.drv-0/source/.crystal/crystal-run-spec.tmp
[0x10f734b18] *Array(Mint::TerminalSnippet::Line)@Array(T)#initialize<Int32>:Pointer(Mint::TerminalSnippet::Line) +120 in /private/tmp/nix-build-mint-0.24.1.drv-0/source/.crystal/crystal-run-spec.tmp
[0x10f734a94] *Array(Mint::TerminalSnippet::Line)@Array(T)::new<Int32>:Array(Mint::TerminalSnippet::Line) +84 in /private/tmp/nix-build-mint-0.24.1.drv-0/source/.crystal/crystal-run-spec.tmp
[0x10f734b8e] *Array(Mint::TerminalSnippet::Line)@Array(T)#+<Array(Mint::TerminalSnippet::Line)>:Array(Mint::TerminalSnippet::Line) +78 in /private/tmp/nix-build-mint-0.24.1.drv-0/source/.crystal/crystal-run-spec.tmp
[0x10f7310f8] *Mint::TerminalSnippet@Mint::TerminalSnippet::render<String, String, Int64, Int64, Int32, Int32>:String +1240 in /private/tmp/nix-build-mint-0.24.1.drv-0/source/.crystal/crystal-run-spec.tmp
[0x10f730c10] *Mint::TerminalSnippet@Mint::TerminalSnippet::render:filename:input:from:to:width<String, String, Int64, Int64, Int32>:String +64 in /private/tmp/nix-build-mint-0.24.1.drv-0/source/.crystal/crystal-run-spec.tmp
[0x10f730959] *Mint::Render::Terminal#snippet<Mint::Error::SnippetData>:Nil +89 in /private/tmp/nix-build-mint-0.24.1.drv-0/source/.crystal/crystal-run-spec.tmp
[0x10ef2183d] *Mint::Error#to_terminal:IO+ +477 in /private/tmp/nix-build-mint-0.24.1.drv-0/source/.crystal/crystal-run-spec.tmp
[0x10edb1485] ~procProc(Nil)@spec/errors_spec.cr:8 +261 in /private/tmp/nix-build-mint-0.24.1.drv-0/source/.crystal/crystal-run-spec.tmp
[0x10efd7316] *Spec::Example#internal_run<Time::Span, Proc(Nil)>:(Array(Spec::Result) | Nil) +246 in /private/tmp/nix-build-mint-0.24.1.drv-0/source/.crystal/crystal-run-spec.tmp
[0x10efd71ff] *Spec::Example#run:Nil +1839 in /private/tmp/nix-build-mint-0.24.1.drv-0/source/.crystal/crystal-run-spec.tmp
[0x10ef7365c] *Spec::RootContext@Spec::Context#internal_run:Nil +124 in /private/tmp/nix-build-mint-0.24.1.drv-0/source/.crystal/crystal-run-spec.tmp
[0x10ef735da] *Spec::RootContext#run:Nil +26 in /private/tmp/nix-build-mint-0.24.1.drv-0/source/.crystal/crystal-run-spec.tmp
[0x10ef46354] *Spec::CLI#execute_examples:Nil +52 in /private/tmp/nix-build-mint-0.24.1.drv-0/source/.crystal/crystal-run-spec.tmp
[0x10ed6484b] ~procProc(Int32, (Exception | Nil), Nil)@/nix/store/ygdvqgh1r5a8jzsvfrz4j06j8a6ipav6-crystal-1.16.3-lib/crystal/spec/dsl.cr:212 +91 in /private/tmp/nix-build-mint-0.24.1.drv-0/source/.crystal/crystal-run-spec.tmp
[0x10ef1532c] *Crystal::AtExitHandlers::run<Int32, (Exception+ | Nil)>:Int32 +492 in /private/tmp/nix-build-mint-0.24.1.drv-0/source/.crystal/crystal-run-spec.tmp
[0x10eebaac1] *Crystal::exit<Int32, (Exception+ | Nil)>:Int32 +33 in /private/tmp/nix-build-mint-0.24.1.drv-0/source/.crystal/crystal-run-spec.tmp
[0x10eebaa26] *Crystal::main<Int32, Pointer(Pointer(UInt8))>:Int32 +102 in /private/tmp/nix-build-mint-0.24.1.drv-0/source/.crystal/crystal-run-spec.tmp
[0x10ed13b6b] main +27 in /private/tmp/nix-build-mint-0.24.1.drv-0/source/.crystal/crystal-run-spec.tmp
[0x7ff80371a418] start +1896 in /usr/lib/dyld</pre>

---
### `aarch64-darwin`

  :x: 4 packages failed to build:

- ameba
- ameba-ls
- crystalline
- mint
