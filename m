From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Incorrect linker flags passed to Rust riscv32imc-unknown-none-elf cross-compiler
Date: Fri, 26 Jan 2024 14:27:37 +0000
Message-ID: <281527.c1912154454@nixpkgs.nixlore.dev>
In-Reply-To: <281527@nixpkgs.nixlore.dev>
References: <281527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281527#issuecomment-1912154454
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alternatively, forcing the use of `LLD` also fixes the issue. However, `platform.isRiscV` is `false` for `stdenv.targetPlatform` even though `rustcTarget = "riscv32imc-unknown-none-elf"` so I had to use `shouldUseLLD = platform: true;` to test. This also seems weird to me?

EDIT: I understand this a bit better now: I didn't set the `platform` value of `crossSystem`, so it was the same as my build machine. But if I set it to something more sensible, like 
```
            crossSystem = lib.systems.examples.riscv32-embedded // {
              rustc.config = "riscv32imc-unknown-none-elf";
            };
```
the flags in my `.cargo/config.toml` file are no longer respected, but the values in a `.config/config` file that nixpkgs generates takes precedence and that causes compilation of my Rust dependencies to fail.
