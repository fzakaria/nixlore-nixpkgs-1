From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Incorrect linker flags passed to Rust riscv32imc-unknown-none-elf cross-compiler
Date: Tue, 19 Nov 2024 20:09:18 +0000
Message-ID: <281527.c2486650833@nixpkgs.nixlore.dev>
In-Reply-To: <281527@nixpkgs.nixlore.dev>
References: <281527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281527#issuecomment-2486650833
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That also works for me (on `x86_64-linux` as well as on a Raspberry Pi) by adding the linker flag `"-C", "linker=rust-lld",` to `.cargo/config.toml`, replacing the `cargoBuildFlags` on the Nix side. Both `cargo build` and `nix build` build and link correctly.
