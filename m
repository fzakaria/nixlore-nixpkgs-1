From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rust debug symbols don't work on aarch64-darwin
Date: Fri, 19 Jan 2024 23:26:43 +0000
Message-ID: <262131.c1901288225@nixpkgs.nixlore.dev>
In-Reply-To: <262131@nixpkgs.nixlore.dev>
References: <262131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262131#issuecomment-1901288225
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interestingly, it looks like debugging works fine in the build context:
```console
$ # add `postInstall = "false";`  to ensure a broken build
$
$ nix build --print-build-logs --keep-failed 2>&1 | grep 'note: keeping build directory'
note: keeping build directory '/private/tmp/nix-build-foo-0.0.1.drv-4'
$ rust-lldb \
    -o 'break set --name a_function' \
    -o run \
    /private/tmp/nix-build-foo-0.0.1.drv-4/sq80ia63py3w190khdjbl45favhccclq-source/target/aarch64-apple-darwin/debug/foo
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
(lldb) target create "/private/tmp/nix-build-foo-0.0.1.drv-4/sq80ia63py3w190khdjbl45favhccclq-source/target/aarch64-apple-darwin/debug/foo"
Current executable set to '/private/tmp/nix-build-foo-0.0.1.drv-4/sq80ia63py3w190khdjbl45favhccclq-source/target/aarch64-apple-darwin/debug/foo' (arm64).
(lldb) break set --name a_function
Breakpoint 1: where = foo`foo::a_function::h19020d20e390a0d3 at main.rs:3:2, address = 0x0000000100002118
(lldb) run
Hello, nix world!
Process 22306 stopped
* thread #1, name = 'main', queue = 'com.apple.main-thread', stop reason = breakpoint 1.1
    frame #0: 0x0000000100002118 foo`foo::a_function::h19020d20e390a0d3 at main.rs:3:2
   1    fn a_function() -> u32 {
   2        7
-> 3    }
   4
   5    fn main() {
   6        println!("Hello, nix world!");
   7        println!("{}", a_function());
Target 0: (foo) stopped.
Process 22306 launched: '/private/tmp/nix-build-foo-0.0.1.drv-4/sq80ia63py3w190khdjbl45favhccclq-source/target/aarch64-apple-darwin/debug/foo' (arm64)
```
Copying the full `target` directory to `$out` lets me poke around:
```nix
postInstall = "cp -r target $out/";
```
Running `dysmutil` on the resulting binary gives some clues, as it looks like it is expecting some debug files to still exist in the build directory, kind of like [this Linux issue from above](https://github.com/NixOS/nixpkgs/issues/262131#issuecomment-1815470439):
```console
$ dsymutil result/target/aarch64-apple-darwin/debug/foo
warning: (arm64) /private/tmp/nix-build-foo-0.0.1.drv-5/zw4jg6n0b9hab81sz64335m0g61idawj-source/target/aarch64-apple-darwin/debug/deps/foo-4a682e74bf822ac5.1pfx2mmrs4upkmh6.rcgu.o unable to open object file: No such file or directory
warning: (arm64) /private/tmp/nix-build-foo-0.0.1.drv-5/zw4jg6n0b9hab81sz64335m0g61idawj-source/target/aarch64-apple-darwin/debug/deps/foo-4a682e74bf822ac5.1rl34xf85451mjgx.rcgu.o unable to open object file: No such file or directory
warning: (arm64) /private/tmp/nix-build-foo-0.0.1.drv-5/zw4jg6n0b9hab81sz64335m0g61idawj-source/target/aarch64-apple-darwin/debug/deps/foo-4a682e74bf822ac5.2ktydfuy1wtf79tn.rcgu.o unable to open object file: No such file or directory
warning: (arm64) /private/tmp/nix-build-foo-0.0.1.drv-5/zw4jg6n0b9hab81sz64335m0g61idawj-source/target/aarch64-apple-darwin/debug/deps/foo-4a682e74bf822ac5.3inpdqfz31nysoki.rcgu.o unable to open object file: No such file or directory
warning: (arm64) /private/tmp/nix-build-foo-0.0.1.drv-5/zw4jg6n0b9hab81sz64335m0g61idawj-source/target/aarch64-apple-darwin/debug/deps/foo-4a682e74bf822ac5.3ylb4hrl4b5mu7cg.rcgu.o unable to open object file: No such file or directory
warning: (arm64) /private/tmp/nix-build-foo-0.0.1.drv-5/zw4jg6n0b9hab81sz64335m0g61idawj-source/target/aarch64-apple-darwin/debug/deps/foo-4a682e74bf822ac5.47fm72wmtd1wvryv.rcgu.o unable to open object file: No such file or directory
error: cannot create bundle: Permission denied
```
