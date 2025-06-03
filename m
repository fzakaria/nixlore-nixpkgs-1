From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv support for compiling Rust packages and crates with architecture extensions
Date: Tue, 03 Jun 2025 12:25:26 +0000
Message-ID: <412763.c2934993692@nixpkgs.nixlore.dev>
In-Reply-To: <412763@nixpkgs.nixlore.dev>
References: <412763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412763#issuecomment-2934993692
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What I tried to point out was is, that the suggested option is already there. 

@Shawn8901  The suggested option is setting `CARGO_CFG_TAFGET_ARCH` to `$my_cpu_micro_arch`, right? As an example, when I run something like:

```
    import nixpkgs {
      localSystem = "x86_64-linux";
      hostPlatform = {
        system = "x86_64-linux";
        gcc.arch = "znver3";
        gcc.tune = "znver3";
        gcc.abi = "64";
      };
      targetPlatform = {
        system = "x86_64-linux";
        gcc.arch = "znver3";
        gcc.tune = "znver3";
        gcc.abi = "64";
      };
    };
```

to set the processor microarch, then print `stdenv.hostPlatform.rust.platform.arch`, I get `x86_64`. This isn't the desired `znver3`, which enables a bunch of vector instructions that the `x86_64` target doesn't have enabled by default. Could you explain a bit further where this is being set? (I suspect I'm missing something)

But, assuming the `znver3` is propagated, I think setting `CARGO_CFG_TARGET_ARCH` solely affects rust crates who conditionally enable code based on that cfg variable. E.g. it does not serve the same purpose as `-C target-cpu=znver3`. To confirm this, I compiled atuin (arbitrarily picked) with `CARGO_CFG_TARGET_ARCH=znver3`, I get a different set of vector instructions enabled (the same as when CARGO_CFG_TARGET_ARCH is unset)  than when I try compiling atuin with `RUSTFLAGS=-C target-cpu=znver3`

Related: Do you have a sense of where `build-rust-crate` is being used? I see `build-rust-package` in use, but `builtins.trace`-es I put into `build-rust-crate` strangely don't seem to be printed.

> If setting the arch for optimizations result in a different option IMHO we should copy that behavior for gcc (so that users can set that on the gcc to).

I believe the bevhaior for gcc is intended to exist both in the overrides for CFlags ([for example](https://noogle.dev/f/pkgs/withCFlags )) and with setting `gcc.tune`/`gcc.arch`. Unfortunately, the former is broken AFAICT.

> but some level of correspondence is desirable, if for no other reason then trying to keep nixpkgs cohesive.

+1 that makes a lot of sense. Maybe we could mirror the gcc.arch/gcc.tune and also mirror `CFLAGS`'s behavior/`withCFlags` with `RUSTFLAGS` and some sort of overlay setter (a sort of `withRustFlags`)?
