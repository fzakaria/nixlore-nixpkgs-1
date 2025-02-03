From: "ajbt200128" <ajbt200128@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tree-sitter: pkgsStatic.tree-sitter fails to build on aarch64-darwin
Date: Mon, 03 Feb 2025 19:22:25 +0000
Message-ID: <379166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379166
X-GitHub-Login: ajbt200128
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

pkgsStatic.tree-sitter cannot be built on aarch64-darwin

### Steps to reproduce

`nix build -L "nixpkgs#pkgsStatic.tree-sitter"` on MacOS m1.

### Expected behaviour

Package builds

### Screenshots

_No response_

### Relevant log output

```console
last 25 log lines:
       > aarch64-apple-darwin-clang -O3 -Wall -Wextra -Wshadow -Wpedantic -Werror=incompatible-pointer-types -std=c11 -fPIC -fvisibility=hidden -Ilib/src -Ilib/src/wasm -Ilib/include   -c -o lib/src/query.o lib/src/query.c
       > aarch64-apple-darwin-clang -O3 -Wall -Wextra -Wshadow -Wpedantic -Werror=incompatible-pointer-types -std=c11 -fPIC -fvisibility=hidden -Ilib/src -Ilib/src/wasm -Ilib/include   -c -o lib/src/stack.o lib/src/stack.c
       > aarch64-apple-darwin-clang -O3 -Wall -Wextra -Wshadow -Wpedantic -Werror=incompatible-pointer-types -std=c11 -fPIC -fvisibility=hidden -Ilib/src -Ilib/src/wasm -Ilib/include   -c -o lib/src/subtree.o lib/src/subtree.c
       > aarch64-apple-darwin-clang -O3 -Wall -Wextra -Wshadow -Wpedantic -Werror=incompatible-pointer-types -std=c11 -fPIC -fvisibility=hidden -Ilib/src -Ilib/src/wasm -Ilib/include   -c -o lib/src/tree.o lib/src/tree.c
       > aarch64-apple-darwin-clang -O3 -Wall -Wextra -Wshadow -Wpedantic -Werror=incompatible-pointer-types -std=c11 -fPIC -fvisibility=hidden -Ilib/src -Ilib/src/wasm -Ilib/include   -c -o lib/src/tree_cursor.o lib/src/tree_cursor.c
       > aarch64-apple-darwin-clang -O3 -Wall -Wextra -Wshadow -Wpedantic -Werror=incompatible-pointer-types -std=c11 -fPIC -fvisibility=hidden -Ilib/src -Ilib/src/wasm -Ilib/include   -c -o lib/src/wasm_store.o lib/src/wasm_store.c
       > aarch64-apple-darwin-ar rcs libtree-sitter.a lib/src/alloc.o lib/src/get_changed_ranges.o lib/src/language.o lib/src/lexer.o lib/src/node.o lib/src/parser.o lib/src/query.o lib/src/stack.o lib/src/subtree.o lib/src/tree.o lib/src/tree_cursor.o lib/src/wasm_store.o
       > aarch64-apple-darwin-clang  -dynamiclib -Wl,-install_name,/nix/store/7580lqamsmhzyq98rk3ska3hcn2nz9jf-tree-sitter-static-aarch64-apple-darwin-0.24.6/lib/libtree-sitter.0.24.dylib lib/src/alloc.o lib/src/get_changed_ranges.o lib/src/language.o lib/src/lexer.o lib/src/node.o lib/src/parser.o lib/src/query.o lib/src/stack.o lib/src/subtree.o lib/src/tree.o lib/src/tree_cursor.o lib/src/wasm_store.o  -o libtree-sitter.dylib
       > ld: warning: directory not found for option '-L/nix/store/06x734dy62b4yjmz2fgl0f1rrmkbhnj7-clang-19.1.6-lib/aarch64-apple-darwin/lib'
       > aarch64-apple-darwin-strip libtree-sitter.dylib
       > sed -e 's|@PROJECT_VERSION@|0.24.6|' \
       >    -e 's|@CMAKE_INSTALL_LIBDIR@|lib|' \
       >   -e 's|@CMAKE_INSTALL_INCLUDEDIR@|include|' \
       >   -e 's|@PROJECT_DESCRIPTION@|An incremental parsing system for programming tools|' \
       >    -e 's|@PROJECT_HOMEPAGE_URL@|https://tree-sitter.github.io/tree-sitter/|' \
       >    -e 's|@CMAKE_INSTALL_PREFIX@|/nix/store/7580lqamsmhzyq98rk3ska3hcn2nz9jf-tree-sitter-static-aarch64-apple-darwin-0.24.6|' lib/tree-sitter.pc.in > tree-sitter.pc
       > install -d '/nix/store/7580lqamsmhzyq98rk3ska3hcn2nz9jf-tree-sitter-static-aarch64-apple-darwin-0.24.6/include'/tree_sitter '/nix/store/7580lqamsmhzyq98rk3ska3hcn2nz9jf-tree-sitter-static-aarch64-apple-darwin-0.24.6/lib/pkgconfig' '/nix/store/7580lqamsmhzyq98rk3ska3hcn2nz9jf-tree-sitter-static-aarch64-apple-darwin-0.24.6/lib'
       > install -m644 lib/include/tree_sitter/api.h '/nix/store/7580lqamsmhzyq98rk3ska3hcn2nz9jf-tree-sitter-static-aarch64-apple-darwin-0.24.6/include'/tree_sitter/api.h
       > install -m644 tree-sitter.pc '/nix/store/7580lqamsmhzyq98rk3ska3hcn2nz9jf-tree-sitter-static-aarch64-apple-darwin-0.24.6/lib/pkgconfig'/tree-sitter.pc
       > install -m644 libtree-sitter.a '/nix/store/7580lqamsmhzyq98rk3ska3hcn2nz9jf-tree-sitter-static-aarch64-apple-darwin-0.24.6/lib'/libtree-sitter.a
       > install -m755 libtree-sitter.dylib '/nix/store/7580lqamsmhzyq98rk3ska3hcn2nz9jf-tree-sitter-static-aarch64-apple-darwin-0.24.6/lib'/libtree-sitter.0.24.dylib
       > ln -sf libtree-sitter.0.24.dylib '/nix/store/7580lqamsmhzyq98rk3ska3hcn2nz9jf-tree-sitter-static-aarch64-apple-darwin-0.24.6/lib'/libtree-sitter.0.dylib
       > ln -sf libtree-sitter.0.dylib '/nix/store/7580lqamsmhzyq98rk3ska3hcn2nz9jf-tree-sitter-static-aarch64-apple-darwin-0.24.6/lib'/libtree-sitter.dylib
       > rm: missing operand
       > Try 'rm --help' for more information.
```

### Additional context

```
    postInstall = ''
      PREFIX=$out make install
      rm $out/lib/*.dylib
    '';
```
makes this work for me!

### System metadata

```
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.6.0, macOS 14.7.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/vg3rs6imxilxn66gf6vb8m98d7ib35f8-source`
```

### Notify maintainers

@Profpatsch 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/379166
