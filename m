From: "neodix42" <neodix42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Can=E2=80=99t_neither_use_nor_compile_static_readline_libra?= =?utf-8?q?ry?=
Date: Sun, 14 Apr 2024 18:31:10 +0000
Message-ID: <288624.c2054147888@nixpkgs.nixlore.dev>
In-Reply-To: <288624@nixpkgs.nixlore.dev>
References: <288624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288624#issuecomment-2054147888
X-GitHub-Login: neodix42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have noticed that within final binary linking stage the parameters -lcurses -lncurses or -ltermcap are not added, so I tried to add them manually, but then got an error:
```
/nix/store/p0p56gzz837fgmfd7lyisghcd7x2fdlc-binutils-2.40/bin/ld: cannot find -lcurses: No such file or directory
/nix/store/p0p56gzz837fgmfd7lyisghcd7x2fdlc-binutils-2.40/bin/ld: cannot find -lncurses: No such file or directory
/nix/store/p0p56gzz837fgmfd7lyisghcd7x2fdlc-binutils-2.40/bin/ld: cannot find -ltermcap: No such file or directory
```

at the same time libcurses.a is present under `/usr/lib/x86-64-linux-gnu/` and `/nix/store/****-ncurses-static-x86-64-unknown-linux-musl-6.4/lib`.

Anyway, I tried both with 23.11 and unstable releases with musl version and my one with overriden buildInputs and the results are below:

**23.11 and unstable with overriden libs return same errors:**

/nix/store/1fn92b0783crypjcxvdv6ycmvi27by0j-binutils-2.40/bin/ld: /nix/store/cgmvwvxjbrw2avqhakzkhz0mrq6cpkip-readline-8.2p1/lib/libreadline.a(display.o): in function `update_line':
(.text+0x4194): undefined reference to `tputs'
/nix/store/1fn92b0783crypjcxvdv6ycmvi27by0j-binutils-2.40/bin/ld: (.text+0x421f): undefined reference to `tgoto'
/nix/store/1fn92b0783crypjcxvdv6ycmvi27by0j-binutils-2.40/bin/ld: (.text+0x4233): undefined reference to `tputs'
/nix/store/1fn92b0783crypjcxvdv6ycmvi27by0j-binutils-2.40/bin/ld: (.text+0x4666): undefined reference to `tputs'

**23.11 and unstable with musl return also same errors:**
```
/nix/store/w9dk8id4zmvmwqy42dyqc2k56nf14qvb-x86_64-unknown-linux-musl-binutils-2.40/bin/x86_64-unknown-linux-musl-ld: /nix/store/az4bx09l9db5xza97d66bkx50vyx07v6-readline-static-x86_64-unknown-linux-musl-8.2p1/lib/libreadline.a(display.o): in function `update_line':
(.text+0x3f85): undefined reference to `tgoto'
/nix/store/w9dk8id4zmvmwqy42dyqc2k56nf14qvb-x86_64-unknown-linux-musl-binutils-2.40/bin/x86_64-unknown-linux-musl-ld: (.text+0x3f99): undefined reference to `tputs'
/nix/store/w9dk8id4zmvmwqy42dyqc2k56nf14qvb-x86_64-unknown-linux-musl-binutils-2.40/bin/x86_64-unknown-linux-musl-ld: (.text+0x405b): undefined reference to `tputs'
/nix/store/w9dk8id4zmvmwqy42dyqc2k56nf14qvb-x86_64-unknown-linux-musl-binutils-2.40/bin/x86_64-unknown-linux-musl-ld: (.text+0x4518): undefined reference to `tputs'
```

This is the linking command of my execuatable named lite-client, I can see that all second and third parties libs are added, except libcurses.

```
FAILED: lite-client/lite-client
: && /nix/store/ac1hb5dc2z4biwgy8mjrhlifffkkrvdq-gcc-wrapper-13.2.0/bin/g++ -march=native -fstrong-eval-order=some -fno-omit-frame-pointer -ffunction-sections -fdata-sections -Wall -Wextra -Wimplicit-fallthrough=2 -Wpointer-arith -Wcast-qual -Wsign-compare -Wduplicated-branches -Wduplicated-cond -Walloc-zero -Wlogical-op -Wno-tautological-compare -Wpointer-arith -Wvla -Wnon-virtual-dtor -Wno-unused-parameter -Wconversion -Wno-sign-conversion -Wno-redundant-move -O3 -DNDEBUG -static-libgcc -static-libstdc++ -static -Wl,--gc-sections -Wl,--exclude-libs,ALL lite-client/CMakeFiles/lite-client.dir/lite-client.cpp.o -o lite-client/lite-client  tdutils/libtdutils.a  tdactor/libtdactor.a  adnl/libadnllite.a  tl/libtl_api.a  tl/libtl_lite_api.a  tl-utils/libtl-lite-utils.a  crypto/libton_crypto.a  crypto/libton_block.a  terminal/libterminal.a  lite-client/liblite-client-common.a  libgit.a  /nix/store/kkngxkszadrhxdzm6nf08jb9ziq9pjws-readline-8.2p10/lib/libreadline.a  adnl/libadnllite.a  tdnet/libtdnet.a  keys/libkeys.a  tl-utils/libtl-utils.a  tl-utils/libtl-lite-utils.a  tl/libtl_lite_api.a  crypto/libton_crypto.a  crypto/libton_block.a  crypto/libton_crypto.a  crypto/libton_block.a  crypto/libton_crypto_core.a  tddb/libtddb_utils.a  -lz  third-party/blst/libblst.a  /nix/store/6qwsqyh7jbqwijn6y8y006y1iwlcjmjy-secp256k1-0.4.1/lib/libsecp256k1.a  /nix/store/ha3vc38qr8lbss547pgj74gqyndg8dza-libsodium-1.0.19/lib/libsodium.a  tdactor/libtdactor.a  tl/libtl_api.a  tdutils/libtdutils.a  /nix/store/i42rzr64hz6qmqpkxgcm6msh4mzb4191-openssl-3.0.13/lib/libcrypto.a  -ldl  /nix/store/1dl21p2k8hjhvgirlykps3271p930cwx-zlib-1.3.1/lib/libz.a  third-party/crc32c/libcrc32c.a
```
