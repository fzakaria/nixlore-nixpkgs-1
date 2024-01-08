From: "abbec" <abbec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clippy not working for cross targets
Date: Mon, 08 Jan 2024 08:32:56 +0000
Message-ID: <278508.c1880566725@nixpkgs.nixlore.dev>
In-Reply-To: <278508@nixpkgs.nixlore.dev>
References: <278508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278508#issuecomment-1880566725
X-GitHub-Login: abbec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure,

```
$ nix-shell -p pkgsCross.mingwW64.buildPackages.cargo pkgsCross.mingwW64.buildPackages.clippy --run "cargo init && cargo clippy --target x86_64-pc-windows-gnu"
     Created binary (application) package
    Checking rust-repro v0.1.0 (/var/tmp/rust-repro)
error[E0463]: can't find crate for `std`
  |
  = note: the `x86_64-pc-windows-gnu` target may not be installed
  = help: consider downloading the target with `rustup target add x86_64-pc-windows-gnu`

error: cannot find macro `println` in this scope
 --> src/main.rs:2:5
  |
2 |     println!("Hello, world!");
  |     ^^^^^^^

error: requires `sized` lang_item

For more information about this error, try `rustc --explain E0463`.
error: could not compile `rust-repro` (bin "rust-repro") due to 3 previous errors
```
