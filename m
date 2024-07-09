From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rust debug symbols don't work on aarch64-darwin
Date: Tue, 09 Jul 2024 16:50:10 +0000
Message-ID: <262131.c2218219446@nixpkgs.nixlore.dev>
In-Reply-To: <262131@nixpkgs.nixlore.dev>
References: <262131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262131#issuecomment-2218219446
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does indeed seem to be an issue with requiring some files from the build directory. If I intentionally fail the build (after creating the debug executable) with `--keep-failed`, make no code changes, then rerun the build without failing, I can copy the required files from the failed build (in `/private/tmp`) to the since-removed build directory for successful build, and debug stuff works.

Repro:
```console
$ # add `postInstall = 'false';` to build
$ nix build --keep-failed
note: keeping build directory '/private/tmp/nix-build-foo-0.0.1.drv-2'
..
$ # remove `postInstall = 'false';`
$ nix build
$
$ # show the files that dsymutil expects but can't find
$ dsymutil result/bin/foo
warning: (arm64) /private/tmp/nix-build-foo-0.0.1.drv-3/qw95jmqh8m1hv6qcbm8psm6wcwjmm632-source/target/aarch64-apple-darwin/debug/deps/foo-4edea90f212240c3.1mph8jkeq6lslull.rcgu.o unable to open object file: No such fil
e or directory
warning: (arm64) /private/tmp/nix-build-foo-0.0.1.drv-3/qw95jmqh8m1hv6qcbm8psm6wcwjmm632-source/target/aarch64-apple-darwin/debug/deps/foo-4edea90f212240c3.26mmc3qleavfut65.rcgu.o unable to open object file: No such fil
e or directory
warning: (arm64) /private/tmp/nix-build-foo-0.0.1.drv-3/qw95jmqh8m1hv6qcbm8psm6wcwjmm632-source/target/aarch64-apple-darwin/debug/deps/foo-4edea90f212240c3.28tzmkjoog9e5ies.rcgu.o unable to open object file: No such fil
e or directory
warning: (arm64) /private/tmp/nix-build-foo-0.0.1.drv-3/qw95jmqh8m1hv6qcbm8psm6wcwjmm632-source/target/aarch64-apple-darwin/debug/deps/foo-4edea90f212240c3.3wbd25whpq64nxph.rcgu.o unable to open object file: No such fil
e or directory
warning: (arm64) /private/tmp/nix-build-foo-0.0.1.drv-3/qw95jmqh8m1hv6qcbm8psm6wcwjmm632-source/target/aarch64-apple-darwin/debug/deps/foo-4edea90f212240c3.47dfdyzh59z3owvd.rcgu.o unable to open object file: No such fil
e or directory
warning: (arm64) /private/tmp/nix-build-foo-0.0.1.drv-3/qw95jmqh8m1hv6qcbm8psm6wcwjmm632-source/target/aarch64-apple-darwin/debug/deps/foo-4edea90f212240c3.5atnikm7efn225fx.rcgu.o unable to open object file: No such fil
e or directory
error: cannot create bundle: Permission denied
$
$ # show that rust-lldb doesn't work
$ rust-lldb --batch -o 'break set --name foo::a_function' -o 'process launch' -o 'source info' result/bin/foo
(lldb) command script import "/Users/n8henrie/.rustup/toolchains/stable-aarch64-apple-darwin/lib/rustlib/etc/lldb_lookup.py"
(lldb) command source -s 0 '/Users/n8henrie/.rustup/toolchains/stable-aarch64-apple-darwin/lib/rustlib/etc/lldb_commands'
Executing commands in '/Users/n8henrie/.rustup/toolchains/stable-aarch64-apple-darwin/lib/rustlib/etc/lldb_commands'.
(lldb) type synthetic add -l lldb_lookup.synthetic_lookup -x ".*" --category Rust
(lldb) type summary add -F lldb_lookup.summary_lookup  -e -x -h "^(alloc::([a-z_]+::)+)String$" --category Rust
(lldb) type summary add -F lldb_lookup.summary_lookup  -e -x -h "^&(mut )?str$" --category Rust
(lldb) type summary add -F lldb_lookup.summary_lookup  -e -x -h "^&(mut )?\\[.+\\]$" --category Rust
(lldb) type summary add -F lldb_lookup.summary_lookup  -e -x -h "^(std::ffi::([a-z_]+::)+)OsString$" --category Rust
(lldb) type summary add -F lldb_lookup.summary_lookup  -e -x -h "^(alloc::([a-z_]+::)+)Vec<.+>$" --category Rust
(lldb) type summary add -F lldb_lookup.summary_lookup  -e -x -h "^(alloc::([a-z_]+::)+)VecDeque<.+>$" --category Rust
(lldb) type summary add -F lldb_lookup.summary_lookup  -e -x -h "^(alloc::([a-z_]+::)+)BTreeSet<.+>$" --category Rust
(lldb) type summary add -F lldb_lookup.summary_lookup  -e -x -h "^(alloc::([a-z_]+::)+)BTreeMap<.+>$" --category Rust
(lldb) type summary add -F lldb_lookup.summary_lookup  -e -x -h "^(std::collections::([a-z_]+::)+)HashMap<.+>$" --category Rust
(lldb) type summary add -F lldb_lookup.summary_lookup  -e -x -h "^(std::collections::([a-z_]+::)+)HashSet<.+>$" --category Rust
(lldb) type summary add -F lldb_lookup.summary_lookup  -e -x -h "^(alloc::([a-z_]+::)+)Rc<.+>$" --category Rust
(lldb) type summary add -F lldb_lookup.summary_lookup  -e -x -h "^(alloc::([a-z_]+::)+)Arc<.+>$" --category Rust
(lldb) type summary add -F lldb_lookup.summary_lookup  -e -x -h "^(core::([a-z_]+::)+)Cell<.+>$" --category Rust
(lldb) type summary add -F lldb_lookup.summary_lookup  -e -x -h "^(core::([a-z_]+::)+)Ref<.+>$" --category Rust
(lldb) type summary add -F lldb_lookup.summary_lookup  -e -x -h "^(core::([a-z_]+::)+)RefMut<.+>$" --category Rust
(lldb) type summary add -F lldb_lookup.summary_lookup  -e -x -h "^(core::([a-z_]+::)+)RefCell<.+>$" --category Rust
(lldb) type summary add -F lldb_lookup.summary_lookup  -e -x -h "^core::num::([a-z_]+::)*NonZero.+$" --category Rust
(lldb) type category enable Rust
(lldb) target create "result/bin/foo"
Current executable set to '/Users/n8henrie/Desktop/nix-rust-debug-info/result/bin/foo' (arm64).
(lldb) break set --name foo::a_function
Breakpoint 1: no locations (pending).
WARNING:  Unable to resolve breakpoint to any actual locations.
(lldb) process launch
Hello, nix world!
7
Process 60234 exited with status = 0 (0x00000000)
Process 60234 launched: '/Users/n8henrie/Desktop/nix-rust-debug-info/result/bin/foo' (arm64)
(lldb) source info
error: No selected frame to use to find the default source.
$ 
$ # create the expected directory tree
$ dsymutil result/bin/foo |&
    awk '/rcgu.o/ { print $3 }' |
    xargs dirname |
    xargs mkdir -p
$ # copy the files from the "failed" build to where dsymutil expects them:
$ dsymutil result/bin/foo |&
    awk '/rcgu.o/ { print $3 }' |
    xargs -n1 basename |
    xargs -n1 find /private/tmp/nix-build-foo-0.0.1.drv-2 -name |
    xargs cp -t /private/tmp/nix-build-foo-0.0.1.drv-3/qw95jmqh8m1hv6qcbm8psm6wcwjmm632-source/target/aarch64-apple-darwin/debug/deps/
$ 
$ # dsymutil now seems happy(-ier)
$ dsymutil result/bin/foo
error: cannot create bundle: Permission denied
$ 
$ # rust-lldb is now happy
$ $ rust-lldb --batch -o 'break set --name foo::a_function' -o 'process launch' -o 'source info' result/bin/foo
(lldb) command script import "/Users/n8henrie/.rustup/toolchains/stable-aarch64-apple-darwin/lib/rustlib/etc/lldb_lookup.py"
(lldb) command source -s 0 '/Users/n8henrie/.rustup/toolchains/stable-aarch64-apple-darwin/lib/rustlib/etc/lldb_commands'
Executing commands in '/Users/n8henrie/.rustup/toolchains/stable-aarch64-apple-darwin/lib/rustlib/etc/lldb_commands'.
(lldb) type synthetic add -l lldb_lookup.synthetic_lookup -x ".*" --category Rust
(lldb) type summary add -F lldb_lookup.summary_lookup  -e -x -h "^(alloc::([a-z_]+::)+)String$" --category Rust
(lldb) type summary add -F lldb_lookup.summary_lookup  -e -x -h "^&(mut )?str$" --category Rust
(lldb) type summary add -F lldb_lookup.summary_lookup  -e -x -h "^&(mut )?\\[.+\\]$" --category Rust
(lldb) type summary add -F lldb_lookup.summary_lookup  -e -x -h "^(std::ffi::([a-z_]+::)+)OsString$" --category Rust
(lldb) type summary add -F lldb_lookup.summary_lookup  -e -x -h "^(alloc::([a-z_]+::)+)Vec<.+>$" --category Rust
(lldb) type summary add -F lldb_lookup.summary_lookup  -e -x -h "^(alloc::([a-z_]+::)+)VecDeque<.+>$" --category Rust
(lldb) type summary add -F lldb_lookup.summary_lookup  -e -x -h "^(alloc::([a-z_]+::)+)BTreeSet<.+>$" --category Rust
(lldb) type summary add -F lldb_lookup.summary_lookup  -e -x -h "^(alloc::([a-z_]+::)+)BTreeMap<.+>$" --category Rust
(lldb) type summary add -F lldb_lookup.summary_lookup  -e -x -h "^(std::collections::([a-z_]+::)+)HashMap<.+>$" --category Rust
(lldb) type summary add -F lldb_lookup.summary_lookup  -e -x -h "^(std::collections::([a-z_]+::)+)HashSet<.+>$" --category Rust
(lldb) type summary add -F lldb_lookup.summary_lookup  -e -x -h "^(alloc::([a-z_]+::)+)Rc<.+>$" --category Rust
(lldb) type summary add -F lldb_lookup.summary_lookup  -e -x -h "^(alloc::([a-z_]+::)+)Arc<.+>$" --category Rust
(lldb) type summary add -F lldb_lookup.summary_lookup  -e -x -h "^(core::([a-z_]+::)+)Cell<.+>$" --category Rust
(lldb) type summary add -F lldb_lookup.summary_lookup  -e -x -h "^(core::([a-z_]+::)+)Ref<.+>$" --category Rust
(lldb) type summary add -F lldb_lookup.summary_lookup  -e -x -h "^(core::([a-z_]+::)+)RefMut<.+>$" --category Rust
(lldb) type summary add -F lldb_lookup.summary_lookup  -e -x -h "^(core::([a-z_]+::)+)RefCell<.+>$" --category Rust
(lldb) type summary add -F lldb_lookup.summary_lookup  -e -x -h "^core::num::([a-z_]+::)*NonZero.+$" --category Rust
(lldb) type category enable Rust
(lldb) target create "result/bin/foo"
Current executable set to '/Users/n8henrie/Desktop/nix-rust-debug-info/result/bin/foo' (arm64).
(lldb) break set --name foo::a_function
Breakpoint 1: where = foo`foo::a_function::hfc72a74ad5045157 at main.rs:3:2, address = 0x00000001000020dc
(lldb) process launch
Hello, nix world!
Process 65395 stopped
* thread #1, name = 'main', queue = 'com.apple.main-thread', stop reason = breakpoint 1.1
    frame #0: 0x00000001000020dc foo`foo::a_function::hfc72a74ad5045157 at main.rs:3:2
   1    fn a_function() -> u32 {
   2        7
-> 3    }
   4
   5    fn main() {
   6        println!("Hello, nix world!");
   7        println!("{}", a_function());
Process 65395 launched: '/Users/n8henrie/Desktop/nix-rust-debug-info/result/bin/foo' (arm64)
(lldb) source info
Lines found in module `foo
[0x00000001000020dc-0x00000001000020e4): /private/tmp/nix-build-foo-0.0.1.drv-2/8sfzzh21621n3h8jdl7ipgycr6i9722r-source/src/main.rs:3:2
```
