From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] naja: 0-unstable-2024-08-27 -> 0-unstable-2025-01-13, fix cross
Date: Wed, 15 Jan 2025 08:58:08 +0000
Message-ID: <373848.c2591996347@nixpkgs.nixlore.dev>
In-Reply-To: <373848@nixpkgs.nixlore.dev>
References: <373848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373848#issuecomment-2591996347
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With `nix build .#pkgsCross.aarch64-multiplatform.naja`, I'm unable to cross-compile this from x86_64-linux to aarch64:

```log
 last 25 log lines:
 > [ 42%] Compiling Cap'n Proto schema snl_implementation.capnp
 > /nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash: line 1: /nix/store/5pbqr4hhyphm1fmfv56y6279vig684xd-capnproto-aarch64-unknown-linux-gnu-1.0.2/bin/capnp: cannot execute binary file: Exec format error
 > make[2]: *** [src/snl/snl/serialization/capnp/CMakeFiles/naja_snl_dump.dir/build.make:81: src/snl/snl/serialization/capnp/snl_interface.capnp.c++] Error 126
 > make[2]: *** Waiting for unfinished jobs....
 > [ 43%] Building CXX object src/snl/formats/verilog/CMakeFiles/naja_snl_verilog.dir/backend/SNLVRLDumper.cpp.o
 > /nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash: line 1: /nix/store/5pbqr4hhyphm1fmfv56y6279vig684xd-capnproto-aarch64-unknown-linux-gnu-1.0.2/bin/capnp: cannot execute binary file: Exec format error
 > make[2]: *** [src/snl/snl/serialization/capnp/CMakeFiles/naja_snl_dump.dir/build.make:74: src/snl/snl/serialization/capnp/snl_common.capnp.c++] Error 126
 > /nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash: line 1: /nix/store/5pbqr4hhyphm1fmfv56y6279vig684xd-capnproto-aarch64-unknown-linux-gnu-1.0.2/bin/capnp: cannot execute binary file: Exec format error
 > make[2]: *** [src/snl/snl/serialization/capnp/CMakeFiles/naja_snl_dump.dir/build.make:88: src/snl/snl/serialization/capnp/snl_implementation.capnp.c++] Error 126
 > make[1]: *** [CMakeFiles/Makefile2:864: src/snl/snl/serialization/capnp/CMakeFiles/naja_snl_dump.dir/all] Error 2
 > make[1]: *** Waiting for unfinished jobs....
 > [ 45%] Building CXX object src/snl/snippets/cpp/CMakeFiles/snl_snippet.dir/SNLSnippet.cpp.o
 > [ 46%] Building CXX object src/dnl/CMakeFiles/naja_dnl.dir/DNL.cpp.o
 > [ 46%] Building CXX object src/snl/formats/liberty/CMakeFiles/naja_snl_liberty.dir/SNLBooleanTree.cpp.o
 > [ 46%] Linking CXX executable snl_snippet
 > [ 46%] Built target snl_snippet
 > [ 46%] Linking CXX static library libnaja_snl_liberty.a
 > [ 46%] Built target naja_snl_liberty
 > [ 46%] Linking CXX shared library libnaja_dnl.so
 > [ 46%] Built target naja_dnl
 > [ 46%] Linking CXX static library libnaja_snl_verilog.a
 > [ 46%] Built target naja_snl_verilog
 > [ 47%] Linking CXX static library libnaja_snl_visual.a
 > [ 47%] Built target naja_snl_visual
 > make: *** [Makefile:136: all] Error 2
```

> Fixed. Though I don't really understand why "libnaja_bne.so" wasn't put in the lib output automatically.

Yeah, I'm quite curious as well.
