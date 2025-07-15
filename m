From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tree-sitter-markdown: disable automatic updates
Date: Tue, 15 Jul 2025 10:45:15 +0000
Message-ID: <425177.c3073116614@nixpkgs.nixlore.dev>
In-Reply-To: <425177@nixpkgs.nixlore.dev>
References: <425177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425177#issuecomment-3073116614
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks!

Looks like the PyPI version doesn't have `parser.h` file (it has others like `parser.c`), I'll try to figure this out when I'll have more time

```console
tree-sitter-markdown> gcc -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -I/nix/store/n09001wfd3d5j2wzvmr4vfpf1pqyvn43-libxcrypt-4.4.38/include -fPIC -DPy_LIMITED_API=0x03090000 -DPY_SSIZE_T_CLEAN -I
tree-sitter-markdown/src -I/nix/store/djck7mx6jad1w0yy6zings96dyxanls6-python3-3.13.5/include/python3.13 -c tree-sitter-markdown-inline/src/parser.c -o build/temp.linux-x86_64-cpython-313/tree-sitter-markdown-i
nline/src/parser.o -std=c11                                                                                                                                                                                       
tree-sitter-markdown> tree-sitter-markdown-inline/src/parser.c:1:10: fatal error: tree_sitter/parser.h: No such file or directory                                                                                 
tree-sitter-markdown>     1 | #include "tree_sitter/parser.h"    
```
