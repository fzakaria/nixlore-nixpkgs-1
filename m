From: "esclear" <esclear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stalwart-mail: 0.9.0 -> 0.9.1
Date: Sun, 11 Aug 2024 17:36:56 +0000
Message-ID: <333507.c2282834447@nixpkgs.nixlore.dev>
In-Reply-To: <333507@nixpkgs.nixlore.dev>
References: <333507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333507#issuecomment-2282834447
X-GitHub-Login: esclear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I've tied it multiple times on multiple machines now.
It failed every time.

```
   Compiling jemallocator v0.5.4
   Compiling console v0.15.8
   Compiling rtoolbox v0.0.2
   Compiling is-terminal v0.4.12
   Compiling encode_unicode v1.0.0
   Compiling number_prefix v0.4.0
   Compiling base64 v0.13.1
   Compiling indicatif v0.17.8
   Compiling jmap-client v0.3.2
   Compiling prettytable-rs v0.10.0
   Compiling rpassword v7.3.1
   Compiling clap v4.5.13
   Compiling managesieve v0.9.0 (/build/source/crates/managesieve)
   Compiling pop3 v0.9.0 (/build/source/crates/pop3)
   Compiling human-size v0.4.3
   Compiling tests v0.1.0 (/build/source/tests)
   Compiling stalwart-cli v0.9.0 (/build/source/crates/cli)
   Compiling mail-server v0.9.0 (/build/source/crates/main)
thread 'main' panicked at cargo-auditable/src/rustc_wrapper.rs:101:39:
called `Option::unwrap()` on a `None` value
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
error: could not compile `mail-server` (bin "stalwart-mail")
error: builder for '/nix/store/caq5pfsnzdjdix3ivczn6j7q5c41jpak-stalwart-mail-0.9.0
.drv' failed with exit code 101
error: 1 dependencies of derivation '/nix/store/c8vjmnhpww3gllf7cjys8vxv8ysj2qq9-ma
n-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/6i07r8awbyz32cx19jgpmhcrmkp3xvpd-st
alwart-mail-0.9.0_fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/l3p6k59nir374ik56c4d63zp5raxrjfw-sy
stem-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/y6gxnmcxr3gizxy7ivkgg8j29g56dl8l-un
it-stalwart-mail.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/f1dlvam0wqv0v1ck0ip7sasmqrijzhan-ni
xos-system-charon-24.05.3803.c306d09c1dc6.drv' failed to build
```

I don't think that stalwart uses cargo-auditable. Rather it appears that it is injected by the nixpkgs rust build process..
