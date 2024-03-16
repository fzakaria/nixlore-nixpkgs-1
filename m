From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_surrealdb:_1.2.1_=E2=86=92_1.3.1?=
Date: Sat, 16 Mar 2024 12:33:16 +0000
Message-ID: <296379.c2001973829@nixpkgs.nixlore.dev>
In-Reply-To: <296379@nixpkgs.nixlore.dev>
References: <296379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296379#issuecomment-2001973829
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There seems to be a compilation failure on the test phase
```
surrealdb>    Compiling reqwest v0.11.24
surrealdb>    Compiling tower-http v0.4.4
surrealdb>    Compiling rocksdb v0.21.0
surrealdb>    Compiling tonic v0.8.3
surrealdb>    Compiling axum-extra v0.7.7
surrealdb>    Compiling opentelemetry-proto v0.2.0
surrealdb>    Compiling opentelemetry-otlp v0.12.0
surrealdb>    Compiling rquickjs v0.5.1
surrealdb>    Compiling surrealdb-core v1.3.1 (/build/source/core)
surrealdb>    Compiling surrealdb v1.3.1 (/build/source/lib)
surrealdb>    Compiling surreal v1.3.1 (/build/source)
surrealdb> error: rustc interrupted by SIGSEGV, printing backtrace
surrealdb>
surrealdb> /nix/store/ybac1h0f1qkf2fp76816cfnw2knr9mh3-rustc-1.76.0/lib/librustc_driver-
98875b63f148d624.so(+0x7bbbd6)[0x7ffff44fabd6]
surrealdb> /nix/store/ksk3rnb0ljx8gngzk19jlmbjyvac4hw6-glibc-2.38-44/lib/libc.so.6(+0x3d
eb0)[0x7ffff3a4beb0]
surrealdb> /nix/store/qlvl2h5yihryfvjdmh3hx4s0qpm15kvn-llvm-17.0.6-lib/lib/libLLVM-17.so
(_ZNK4llvm8Constant23removeDeadConstantUsersEv+0x20)[0x7fffebeb1c70]
surrealdb> /nix/store/qlvl2h5yihryfvjdmh3hx4s0qpm15kvn-llvm-17.0.6-lib/lib/libLLVM-17.so
(_ZN4llvm13GlobalDCEPass3runERNS_6ModuleERNS_15AnalysisManagerIS1_JEEE+0x375)[0x7fffed4c
88d5]
surrealdb> /nix/store/qlvl2h5yihryfvjdmh3hx4s0qpm15kvn-llvm-17.0.6-lib/lib/libLLVM-17.so
(+0x38bd251)[0x7fffee8e3251]
surrealdb> /nix/store/qlvl2h5yihryfvjdmh3hx4s0qpm15kvn-llvm-17.0.6-lib/lib/libLLVM-17.so
(_ZN4llvm11PassManagerINS_6ModuleENS_15AnalysisManagerIS1_JEEEJEE3runERS1_RS3_+0x10e)[0x
7fffec004a9e]
surrealdb> /nix/store/ybac1h0f1qkf2fp76816cfnw2knr9mh3-rustc-1.76.0/lib/librustc_driver-
98875b63f148d624.so(LLVMRustOptimize+0x8c4)[0x7ffff48a16a4]
surrealdb> /nix/store/ybac1h0f1qkf2fp76816cfnw2knr9mh3-rustc-1.76.0/lib/librustc_driver-
surrealdb> /nix/store/ybac1h0f1qkf2fp76816cfnw2knr9mh3-rustc-1.76.0/lib/librustc_driver-
surrealdb> /nix/store/ybac1h0f1qkf2fp76816cfnw2knr9mh3-rustc-1.76.0/lib/librustc_driver-
surrealdb> /nix/store/ybac1h0f1qkf2fp76816cfnw2knr9mh3-rustc-1.76.0/lib/librustc_driver-
surrealdb> /nix/store/ybac1h0f1qkf2fp76816cfnw2knr9mh3-rustc-1.76.0/lib/libstd-617774f85
surrealdb> /nix/store/ksk3rnb0ljx8gngzk19jlmbjyvac4hw6-glibc-2.38-44/lib/libc.so.6(+0x8b
surrealdb> /nix/store/ksk3rnb0ljx8gngzk19jlmbjyvac4hw6-glibc-2.38-44/lib/libc.so.6(+0x10
surrealdb>
surrealdb> note: we would appreciate a report at https://github.com/rust-lang/rust
surrealdb> thread 'main' panicked at cargo-auditable/src/rustc_wrapper.rs:91:39:
surrealdb> called `Option::unwrap()` on a `None` value
surrealdb> note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
surrealdb> error: could not compile `surreal` (test "http_integration")
surrealdb> warning: build failed, waiting for other jobs to finish...
surrealdb> error: rustc interrupted by SIGSEGV, printing backtrace
surrealdb>
```
(on linux-x86_64)
