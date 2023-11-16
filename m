From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rust debug symbols don't work on aarch64-darwin
Date: Thu, 16 Nov 2023 21:55:55 +0000
Message-ID: <262131.c1815377058@nixpkgs.nixlore.dev>
In-Reply-To: <262131@nixpkgs.nixlore.dev>
References: <262131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262131#issuecomment-1815377058
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to debug on NixOS, as I'm seeing the same behavior there; if I build with `cargo`, `rust-lldb` works as expected. However if I build with `buildRustPackage`, it doesn't.

Using this rust code:
```rust
// src/main.rs
fn a_function() -> u32 {
    dbg!("this is from debug!");
    4
}

fn main() {
    println!("{}", a_function());
    println!("Hello, world!");
}
```
And this flake:
```nix
{
  description = "A very basic flake";

  outputs = {
    self,
    nixpkgs,
  }: let
    system = "x86_64-linux";
    pkgs = import nixpkgs {inherit system;};
  in {
    packages.${system}.default =
      (pkgs.rustPlatform.buildRustPackage
        {
          name = "foo";
          version = "0.0";
          src = ./.;
          cargoLock.lockFile = ./Cargo.lock;
          buildType = "debug";
          dontStrip = true;
        });

    devShells.${system}.default = pkgs.mkShell {
      buildInputs = with pkgs; [
        cargo
        rustc
        lldb
      ];
    };
  };
}
```
I can build both:
```console
$ nix develop --command cargo build && nix build
 Compiling foo v0.1.0 (/tmp/tmp.mNq58GA7gq)
    Finished dev [unoptimized + debuginfo] target(s) in 0.15s
```
but rust-lldb only works properly on the cargo-built binary in `target` (note the source code output):
```
$ nix develop -c rust-lldb -o 'break set --name a_function' -o run ./target/debug/foo
(lldb) command script import "/nix/store/c499bnj66hjflsc7f4i4ahggbb491mc7-rustc-1.69.0/lib/rustlib/etc/lldb_lookup.py"
(lldb) command source -s 0 '/nix/store/c499bnj66hjflsc7f4i4ahggbb491mc7-rustc-1.69.0/lib/rustlib/etc/lldb_commands'
Executing commands in '/nix/store/c499bnj66hjflsc7f4i4ahggbb491mc7-rustc-1.69.0/lib/rustlib/etc/lldb_commands'.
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
(lldb) target create "./target/debug/foo"
Current executable set to '/tmp/tmp.mNq58GA7gq/target/debug/foo' (x86_64).
(lldb) break set --name a_function
Breakpoint 1: where = foo`foo::a_function::hdfc1e34eed693ebe + 7 at main.rs:3:5, address = 0x0000000000008aa7
(lldb) run
Process 2650157 stopped
* thread #1, name = 'foo', stop reason = breakpoint 1.1
    frame #0: 0x000055555555caa7 foo`foo::a_function::hdfc1e34eed693ebe at main.rs:3:5
   1    // src/main.rs
   2    fn a_function() -> u32 {
-> 3        dbg!("this is from debug!");
   4        4
   5    }
   6   
   7    fn main() {
Process 2650157 launched: '/tmp/tmp.mNq58GA7gq/target/debug/foo' (x86_64)
```
as opposed to the nix-build binary in `./result` (notice the absence of course code):
```
$ nix develop -c rust-lldb -o 'break set --name a_function' -o run ./result/bin/foo
(lldb) command script import "/nix/store/c499bnj66hjflsc7f4i4ahggbb491mc7-rustc-1.69.0/lib/rustlib/etc/lldb_lookup.py"
(lldb) command source -s 0 '/nix/store/c499bnj66hjflsc7f4i4ahggbb491mc7-rustc-1.69.0/lib/rustlib/etc/lldb_commands'
Executing commands in '/nix/store/c499bnj66hjflsc7f4i4ahggbb491mc7-rustc-1.69.0/lib/rustlib/etc/lldb_commands'.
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
(lldb) target create "./result/bin/foo"
Current executable set to '/tmp/tmp.mNq58GA7gq/result/bin/foo' (x86_64).
(lldb) break set --name a_function
Breakpoint 1: where = foo`foo::a_function::h66a4e6ae23f39361 + 7 at main.rs:3:5, address = 0x0000000000008b17
(lldb) run
Process 2654490 stopped
* thread #1, name = 'foo', stop reason = breakpoint 1.1
    frame #0: 0x000055555555cb17 foo`foo::a_function::h66a4e6ae23f39361 at main.rs:3:5
Process 2654490 launched: '/tmp/tmp.mNq58GA7gq/result/bin/foo' (x86_64)
(lldb) 
```
Using the exact build command from `nix build --print-build-logs --rebuild` works fine (just like running from cargo directly):
```
env CC_x86_64-unknown-linux-gnu=/nix/store/3hbxw05vfs6m1155xa6pvribs3bv777n-gcc-wrapper-12.2.0/bin/cc CXX_x86_64-unknown-linux-gnu=/nix/store/3hbxw05vfs6m1155xa6pvribs3bv777n-gcc-wrapper-12.2.0/bin/c++ CC_x86_64-unknown-linux-gnu=/nix/store/3hbxw05vfs6m1155xa6pvribs3bv777n-gcc-wrapper-12.2.0/bin/cc CXX_x86_64-unknown-linux-gnu=/nix/store/3hbxw05vfs6m1155xa6pvribs3bv777n-gcc-wrapper-12.2.0/bin/c++ cargo build -j 16 --target x86_64-unknown-linux-gnu --frozen
```
I even tried overriding `installPhase` to see if the default build process was removing some files critical for debug output, but it doesn't seem to change anything:
```
= (buildRustPackage { ... })
    .overrideAttrs (old: {                                                                                                                                                                                                            
    installPhase = ''                                                                                                                                                                                                               
        cp -a target $out                                                                                                                                                                                                             
    '';                                                                                                                                                                                                                             
})                                                                                                                                                                                                                                
```
After this, running rust-lldb on the binary at `result/x86_64-unknown-linux-gnu/debug/foo` behaves just like the one at `result/bin/foo` -- doesn't work.

What else can I try?
