From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rust debug symbols don't work on aarch64-darwin
Date: Fri, 19 Jan 2024 21:48:07 +0000
Message-ID: <262131.c1901162285@nixpkgs.nixlore.dev>
In-Reply-To: <262131@nixpkgs.nixlore.dev>
References: <262131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262131#issuecomment-1901162285
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like some symbols are missing:

Looking at this:
```rust
fn a_function() -> u32 {
    7
}

fn main() {
    println!("Hello, nix world!");
    println!("{}", a_function());
}
```
I get the following with a native cargo-built binary:
```console
$ objdump -S target/debug/foo | grep a_function
00000001000014b0 <__ZN3foo10a_function17h8e2c0e9f3fe54aedE>:
fn a_function() -> u32 {
    println!("{}", a_function());
   1000014ec:   97fffff1        bl      1000014b0 <__ZN3foo10a_function17h8e2c0e9f3fe54aedE>
```
but this with nix:
```console
$ objdump -S result/bin/foo | grep a_function
0000000100002118 <__ZN3foo10a_function17h19020d20e390a0d3E>:
   100002154:   97fffff1        bl      100002118 <__ZN3foo10a_function17h19020d20e390a0d3E>
```
The missing plaintext `fn a_function() -> u32 {` seems to suggest a problem in generating the debug symbols I would think.
