From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Incorrect linker flags passed to Rust riscv32imc-unknown-none-elf cross-compiler
Date: Thu, 27 Mar 2025 08:18:37 +0000
Message-ID: <281527.c2757131938@nixpkgs.nixlore.dev>
In-Reply-To: <281527@nixpkgs.nixlore.dev>
References: <281527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281527#issuecomment-2757131938
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * Is it a good idea to default  `linkerFor*` to `ccFor*` [here](https://github.com/NixOS/nixpkgs/blob/ba66cae43ec4af7c4a6387772daf7851eb56f9fa/pkgs/build-support/rust/lib/default.nix#L29) ?

To default, yes, because that's how it works for common platforms, but it sounds like rustc might expect the linker to be set to an actual linker on some platforms. If so, we should set linkerFor differently on those platforms.

> * Is it a good idea to ignore the project's `.cargo/config.toml` file ?

Unfortunately yes, because the vast majority of those files contain configuration that is specific to the project developer's setup, like hardcoding the name of a compiler, or setting flags we wouldn't want in Nixpkgs.
