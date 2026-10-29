From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: add libedit
Date: Thu, 29 Oct 2026 22:28:38 +0000
Message-ID: <300157.c6509847607@nixpkgs.nixlore.dev>
In-Reply-To: <300157@nixpkgs.nixlore.dev>
References: <300157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300157#issuecomment-6509847607
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do think this is still applicable, thanks for mentioning this, I've rebased (well, basically rewritten the patch cuz everything moved around since it was originally written). Needs some darwin maintainer eyes on it.

Expected result on macOS:
```
$ ./result/bin/clang-repl
clang-repl> in<TAB>
int
clang-repl> int 
__clang_Interpreter_NewTag
const
operator
volatile
clang-repl> int f = 2;
clang-repl>
```
libedit winds up in the stdenv on macOS due to libllvm which may be
undesirable? It's pretty small, so I'm not sure! It doesn't wind up in
the runtime closure of pkgs.hello on macOS. I'm not 100% confident in my
changes to the macOS stages.
On inspection on macOS, libedit is a build-time but not runtime input to
pkgs.stdenvNoCC (hm...), and expectedly a runtime input to pkgs.stdenv.

I've built up to pkgsLLVM.hello on x86_64-linux and pkgs.hello on
aarch64-darwin.
