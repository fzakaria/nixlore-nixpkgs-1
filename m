From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Incorrect linker flags passed to Rust riscv32imc-unknown-none-elf cross-compiler
Date: Tue, 19 Nov 2024 02:14:33 +0000
Message-ID: <281527.c2484562824@nixpkgs.nixlore.dev>
In-Reply-To: <281527@nixpkgs.nixlore.dev>
References: <281527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281527#issuecomment-2484562824
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Noting that it compiles fine natively with cargo, I printed linker flags with `RUSTFLAGS='--print link-args' cargo build` and saw that it was using `rust-lld`. Sure enough, this seems to do the trick:

```
cargoBuildFlags = [
    "--config target.riscv32imc-unknown-none-elf.linker='rust-lld'"
];
```

EDIT: As does this, (obviously?):

```
  RUSTFLAGS = [
    "-C linker=rust-lld"
];
```
