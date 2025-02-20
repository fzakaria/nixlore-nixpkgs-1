From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustc: add wasm32v1-none target
Date: Thu, 20 Feb 2025 22:08:00 +0000
Message-ID: <383765.c2672799517@nixpkgs.nixlore.dev>
In-Reply-To: <383765@nixpkgs.nixlore.dev>
References: <383765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383765#issuecomment-2672799517
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
rustc> Documenting stage2 library {alloc, core, panic_abort, panic_unwind, proc_macro, profiler_builtins, std, sysroot, test, unwind} in HTML format (x86_64-unknown-linux-gnu -> wasm32v1-none)
rustc>    Compiling shlex v1.3.0
rustc>     Checking core v0.0.0 (/build/rustc-1.84.0-src/library/core)
rustc>    Compiling libc v0.2.162
rustc>    Compiling std v0.0.0 (/build/rustc-1.84.0-src/library/std)
rustc>  Documenting core v0.0.0 (/build/rustc-1.84.0-src/library/core)
rustc>    Compiling cc v1.1.22
rustc>    Compiling compiler_builtins v0.1.138
rustc>     Checking rustc-std-workspace-core v1.99.0 (/build/rustc-1.84.0-src/library/rustc-std-workspace-core)
rustc>     Checking alloc v0.0.0 (/build/rustc-1.84.0-src/library/alloc)
rustc>     Checking cfg-if v1.0.0
rustc>     Checking rustc-demangle v0.1.24
rustc>  Documenting alloc v0.0.0 (/build/rustc-1.84.0-src/library/alloc)
rustc>     Checking unwind v0.0.0 (/build/rustc-1.84.0-src/library/unwind)
rustc>     Checking rustc-std-workspace-alloc v1.99.0 (/build/rustc-1.84.0-src/library/rustc-std-workspace-alloc)
rustc>     Checking panic_abort v0.0.0 (/build/rustc-1.84.0-src/library/panic_abort)
rustc>     Checking hashbrown v0.15.0
rustc>     Checking std_detect v0.1.5 (/build/rustc-1.84.0-src/library/stdarch/crates/std_detect)
rustc>  Documenting std v0.0.0 (/build/rustc-1.84.0-src/library/std)
rustc> warning: dropping unsupported crate type `dylib` for target `wasm32v1-none`
rustc> error[E0433]: failed to resolve: use of undeclared crate or module `dlmalloc`
rustc>   --> std/src/sys/alloc/wasm.rs:24:43
rustc>    |
rustc> 24 | static mut DLMALLOC: dlmalloc::Dlmalloc = dlmalloc::Dlmalloc::new();
rustc>    |                                           ^^^^^^^^ use of undeclared crate or module `dlmalloc`
rustc> error[E0425]: cannot find function `fill_bytes` in module `sys`
rustc>   --> std/src/random.rs:67:14
rustc>    |
rustc> 67 |         sys::fill_bytes(bytes)
rustc>    |              ^^^^^^^^^^ not found in `sys`
rustc> error[E0433]: failed to resolve: could not resolve path `dlmalloc::Dlmalloc::new`
rustc>   --> std/src/sys/alloc/wasm.rs:24:43
rustc>    |
rustc> 24 | static mut DLMALLOC: dlmalloc::Dlmalloc = dlmalloc::Dlmalloc::new();
rustc>    |                                           ^^^^^^^^^^^^^^^^^^^^^^^ could not resolve path `dlmalloc::Dlmalloc::new`
rustc>    |
rustc>    = note: this error was originally ignored because you are running `rustdoc`
rustc>    = note: try running again with `rustc` or `cargo check` and you may get a more detailed error
rustc> error[E0433]: failed to resolve: use of undeclared crate or module `dlmalloc`
rustc>   --> std/src/sys/alloc/wasm.rs:24:22
rustc>    |
rustc> 24 | static mut DLMALLOC: dlmalloc::Dlmalloc = dlmalloc::Dlmalloc::new();
rustc>    |                      ^^^^^^^^ use of undeclared crate or module `dlmalloc`
rustc> For more information about this error, try `rustc --explain E0433`.
rustc> error: could not document `std`
rustc> warning: build failed, waiting for other jobs to finish...
rustc> error[E0425]: cannot find function `fill_bytes` in this scope
rustc>   --> std/src/sys/random/mod.rs:94:5
rustc>    |
rustc> 94 |     fill_bytes(&mut buf);
rustc>    |     ^^^^^^^^^^ not found in this scope
rustc> Some errors have detailed explanations: E0425, E0433.
rustc> For more information about an error, try `rustc --explain E0425`.
rustc> warning: `std` (lib) generated 1 warning
rustc> error: could not compile `std` (lib) due to 4 previous errors; 1 warning emitted
rustc> Command has failed. Rerun with -v to see more details.
rustc> Build completed unsuccessfully in 0:01:36
rustc> make: *** [Makefile:20: all] Error 1
```
