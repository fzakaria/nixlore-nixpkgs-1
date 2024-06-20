From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Incorrect linker flags passed to Rust riscv32imc-unknown-none-elf cross-compiler
Date: Thu, 20 Jun 2024 14:46:50 +0000
Message-ID: <281527.c2180895330@nixpkgs.nixlore.dev>
In-Reply-To: <281527@nixpkgs.nixlore.dev>
References: <281527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281527#issuecomment-2180895330
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh, I have no idea how I missed the notification on this post.

I've recently tried to get a new project for the esp32c3 compiling, and I've had to review my own blog post multiple times. I'm still having to use the oxalica overlay (in order to get a rust compiler with the appropriate toolchain), but I've been able to get it to compile with the new (crates.io-available) `esp-wifi` 0.6.0.

I would be interested in dropping the oxalica dependency and building with pure nixpkgs / rust if possible. However, it looks like https://github.com/SFrijters/esp32-c3-nix-rust-test is using oxalica as well, I'm not sure if there is currently a process to get an `aarch64-darwin` rustc with the `riscv32imc-unknown-none-elf` toolchain with just nixpkgs.

> Changing the nixpkgs input from release-23.05 to release-23.11 and updating the lock file broke the linker.

I'm primarily on aarch64-darwin (though I also use aarch64-linux and x86_64-linux), and I've had to pin nixpkgs to 23.05 due to [this issue](https://github.com/NixOS/nixpkgs/issues/180771#issuecomment-2124815168). Interesting that a separate issue is blocking gcc-based toolchains from updating as well.
