From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Incorrect linker flags passed to Rust riscv32imc-unknown-none-elf cross-compiler
Date: Thu, 20 Jun 2024 15:23:33 +0000
Message-ID: <281527.c2180971963@nixpkgs.nixlore.dev>
In-Reply-To: <281527@nixpkgs.nixlore.dev>
References: <281527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281527#issuecomment-2180971963
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at https://github.com/SFrijters/nix-qemu-esp32c3-rust-example/blob/master/flake.nix

> We do not set system to something riscv related, which is kinda weird

Because we're using rust to cross-compile, not nix. If you were just using a standard rustup / rust install, you'd have an x86_64-linux rust binary, `rustup target add riscv32imc-unknown-none-elf` (and probably something about nightly and `rust-src`), and then compile using your x86_64-linux rustc. We're basically doing the same thing -- the `oxalica` stuff is taking care of getting the hostSystem-targeted binary with the toolchain, we're just using `crossSystem` to tell nix to build with `--target=my-esp32c3-target`.

Setting `system` to something espressif in `crossSystem` would be telling it to use a `rustc` compiled natively for the esp32c3 architecture. At least I think that's what's going on.

Speaking of which, I had used `rustc.config = "riscv32imc-unknown-none-elf";` but I notice you changed that for [`rust.rustcTarget = "riscv32imc-unknown-none-elf";`](https://github.com/SFrijters/nix-qemu-esp32c3-rust-example/blob/85d66ecb80e0c623ea21aa3d8f697004b8a7bc80/flake.nix#L34C13-L34C62), which is admittedly more readable / intuitive. Any other benefits to changing this?
