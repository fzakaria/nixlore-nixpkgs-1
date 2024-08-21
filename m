From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tokei: 12.1.2 -> 13.0.0-alpha.4
Date: Wed, 21 Aug 2024 21:25:26 +0000
Message-ID: <336118.c2303039689@nixpkgs.nixlore.dev>
In-Reply-To: <336118@nixpkgs.nixlore.dev>
References: <336118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336118#issuecomment-2303039689
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 336118` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- emacsPackages.tokei
- tokei

Path handling seems to be broken:
```
> results/tokei/bin/tokei --exclude nixpkgs
thread 'main' panicked at /build/tokei-13.0.0-alpha.3-vendor.tar.gz/clap_builder/src/parser/error.rs:32:9:
Mismatch between definition and access of `exclude`. Could not downcast to TypeId { t: (13369810092395217272, 7199936582794304877) }, need to downcast to TypeId { t: (12860632812102975081, 3350365521333402252) }

note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
Aborted (core dumped)

> results/tokei/bin/tokei logs
thread 'main' panicked at /build/tokei-13.0.0-alpha.3-vendor.tar.gz/clap_builder/src/parser/error.rs:32:9:
Mismatch between definition and access of `input`. Could not downcast to TypeId { t: (13369810092395217272, 7199936582794304877) }, need to downcast to TypeId { t: (12860632812102975081, 3350365521333402252) }

note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
Aborted (core dumped)
```
