From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tree-sitter: fix cross build
Date: Mon, 27 Jan 2025 15:43:42 +0000
Message-ID: <377333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377333
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#308283 for tree-sitter.

The static build currently fails: (note this is with PIE enabled)
```
x86_64-unknown-linux-musl-gcc  -shared -Wl,-soname,libtree-sitter.so.0.24 lib/src/alloc.o lib/src/get_changed_ranges.o lib/src/language.o lib/src/lexer.o lib/src/node.o lib/src/parser.o lib/src/query.o lib/src/stack.o lib/src/subtree.o l
ib/src/tree.o lib/src/tree_cursor.o lib/src/wasm_store.o  -o libtree-sitter.so
/nix/store/lz2qxy42fgvzcxhr705mpz19iplkz6qs-x86_64-unknown-linux-musl-binutils-2.43.1/bin/x86_64-unknown-linux-musl-ld: /nix/store/s4bazsx9537xm2ss0nrphhbs10agmm4y-x86_64-unknown-linux-musl-gcc-14-20241116/lib/gcc/x86_64-unknown-linux-mu
sl/14.2.1/crtbeginT.o: relocation R_X86_64_32 against hidden symbol `__TMC_END__' can not be used when making a shared object
/nix/store/lz2qxy42fgvzcxhr705mpz19iplkz6qs-x86_64-unknown-linux-musl-binutils-2.43.1/bin/x86_64-unknown-linux-musl-ld: failed to set dynamic section sizes: bad value
```

## Things done

- Built on platform(s)
  - [x] x86_64-linux: and cross to aarch64
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/377333
base-commit: 5b1b7838b63129f7e5c67e11d3c1b8a6bf1fdc0e
