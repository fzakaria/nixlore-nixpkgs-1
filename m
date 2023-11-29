From: "eikooc" <eikooc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GCC internal compiler error: Segmentation fault
Date: Wed, 29 Nov 2023 07:21:31 +0000
Message-ID: <271386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271386
X-GitHub-Login: eikooc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Hi. I do not know if this is the appropriate place to file this.
I have been using a _shell.nix_ file for a while and it has worked flawlessly.
Now it seems to crash during compilation.

I am quite new to Nix and don't know if this helps but my GCC environment is:
`gcc (Ubuntu 11.4.0-1ubuntu1~22.04) 11.4.0`.

But shouldn't Nix be oblivious to this and "just work" if it works on one machine?

I've attached the trace at the bottom under additional context.

**Steps To Reproduce**

1. Use this shell.nix file
```nix
{ pkgs ? import <nixpkgs> {} }:
let
  easy-ps = import (
    pkgs.fetchFromGitHub {
      owner = "justinwoo";
      repo = "easy-purescript-nix";
      rev = "5dca2f0f3b9ec0bceabb23fa1fd2b5f8ec30fa53";
      sha256 = "1vsc08ik9rs7vhnv8bg6bqf6gyqvywjfr5502rw1wpird74whhcs";
    }
  ) {
    inherit pkgs;
  };
in
pkgs.mkShell {
  buildInputs = [ easy-ps.purs easy-ps.spago easy-ps.purs-tidy pkgs.esbuild pkgs.nodejs-16_x ];
  shellHook = ''
      alias e="exit"
      alias cc="clear"
    '';
}
```
2. Run `nix-shell`
3. See the segmentation fault.

**Expected behavior**

I expect it to compile and then have `purs` available

**`nix-env --version` output**

nix-env (Nix) 2.17.0

**Additional context**
```
In file included from /nix/store/ha21dh86hkl3065bgzfrg7zh6f45lmbf-gcc-12.3.0/include/c++/12.3.0/vector:64,
                 from ../deps/v8/src/codegen/code-comments.h:10,
                 from ../deps/v8/src/codegen/assembler.h:43,
                 from ../deps/v8/src/codegen/assembler-inl.h:8,
                 from ../deps/v8/src/compiler/c-linkage.cc:5:
/nix/store/ha21dh86hkl3065bgzfrg7zh6f45lmbf-gcc-12.3.0/include/c++/12.3.0/bits/stl_vector.h:423:11: internal compiler error: Segmentation fault
  423 |     class vector : protected _Vector_base<_Tp, _Alloc>
      |           ^~~~~~
0x1baca57 diagnostic_impl(rich_location*, diagnostic_metadata const*, int, char const*, __va_list_tag (*) [1], diagnostic_t)
        ???:0
0x1bad8a7 internal_error(char const*, ...)
        ???:0
0xddc31f crash_signal(int)
        ???:0
0x1051985 protected_set_expr_location(tree_node*, unsigned int)
        ???:0
0x7e48ef cp_parser_identifier(cp_parser*)
        ???:0
0x7fabed cp_parser_class_specifier_1(cp_parser*)
        ???:0
0x7fb5b6 cp_parser_type_specifier(cp_parser*, int, cp_decl_specifier_seq*, bool, int*, bool*)
        ???:0
0x7fc5b1 cp_parser_decl_specifier_seq(cp_parser*, int, cp_decl_specifier_seq*, int*)
        ???:0
0x8288af cp_parser_single_declaration(cp_parser*, vec<deferred_access_check, va_gc, vl_embed>*, bool, bool, bool*)
        ???:0
0x828d06 cp_parser_template_declaration_after_parameters(cp_parser*, tree_node*, bool)
        ???:0
0x82941a cp_parser_explicit_template_declaration(cp_parser*, bool)
        ???:0
0x82bd81 cp_parser_declaration(cp_parser*, tree_node*)
        ???:0
0x82b349 cp_parser_declaration_seq_opt(cp_parser*)
        ???:0
0x82b7b4 cp_parser_namespace_definition(cp_parser*)
        ???:0
0x82beb7 cp_parser_declaration(cp_parser*, tree_node*)
        ???:0
0x82c839 c_parse_file()
        ???:0
0x91b3ed c_common_parse_file()
        ???:0
Please submit a full bug report, with preprocessed source (by using -freport-bug).
Please include the complete backtrace with any bug report.
See <https://gcc.gnu.org/bugs/> for instructions.
make[1]: *** [tools/v8_gypfiles/v8_compiler.target.mk:251: /build/node-v14.21.3/out/Release/obj.target/v8_compiler/deps/v8/src/compiler/c-linkage.o] Error 1
make[1]: *** Waiting for unfinished jobs....
rm d9a19c974ad094b147be228d9bec4e3dae9b65d6.intermediate 0376117e94b54589710eead9ff318cd1032a04fe.intermediate 3d6dfab4ba401ad292e52723c36fbb7b6ebfec2b.intermediate
make: *** [Makefile:109: node] Error 2
error: builder for '/nix/store/7jnxw5917zdhv0wlf2iinsapr243hqq5-nodejs-14.21.3.drv' failed with exit code 2
error: 1 dependencies of derivation '/nix/store/dv4igmq6xsjqcg5wn7qi0fhb65nm6q8a-node_purs-tidy-0.9.0.drv' failed to build
error: build of '/nix/store/6cswdf69hdlzv6r6jyk154iqamdkf0xb-spago-0.20.9.drv', '/nix/store/dv4igmq6xsjqcg5wn7qi0fhb65nm6q8a-node_purs-tidy-0.9.0.drv' failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/271386
