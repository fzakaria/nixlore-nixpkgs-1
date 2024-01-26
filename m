From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Incorrect linker flags passed to Rust riscv32imc-unknown-none-elf cross-compiler
Date: Fri, 26 Jan 2024 12:48:20 +0000
Message-ID: <281527.c1912019276@nixpkgs.nixlore.dev>
In-Reply-To: <281527@nixpkgs.nixlore.dev>
References: <281527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281527#issuecomment-1912019276
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked a bit more into this: the problem is fixed when [`"CARGO_TARGET_${stdenv.hostPlatform.rust.cargoEnvVarTarget}_LINKER=${linkerForHost}"`](https://github.com/NixOS/nixpkgs/blob/e78f177a8a7a79d6c7e1fcfe509901e87658ec63/pkgs/build-support/rust/lib/default.nix#L72) is not set explicitly. But I don't know what default decision `cargo build` makes when this variable is not present, or why it doesn't figure out the correct flags when it is. Any help is still appreciated.
