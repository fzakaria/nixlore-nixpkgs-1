From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hare: embed paths for cross-compilation toolchains
Date: Mon, 18 Dec 2023 15:10:58 +0000
Message-ID: <274565.rc1430284386@nixpkgs.nixlore.dev>
In-Reply-To: <274565.rc1429366633@nixpkgs.nixlore.dev>
References: <274565@nixpkgs.nixlore.dev> <274565.rc1429366633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274565#discussion_r1430284386
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hare/package.nix b/pkgs/by-name/ha/hare/package.nix
> @@ -37,7 +71,14 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  ] ++ lib.lists.optional enableCrossCompilation
> +    # Set paths for cross-compilation toolchains
> +    (substituteAll {
> +      src = ./002-cross-compilation.patch;
> +      inherit (tools.x86_64) x86_64_ld x86_64_as x86_64_cc;
> +      inherit (tools.aarch64) aarch64_ld aarch64_as aarch64_cc;
> +      inherit (tools.riscv64) riscv64_ld riscv64_as riscv64_cc;
> +    });

Here are the `strings` output after such change on a `Hare` binary built for `x86_64`:
```console
[user@hostname:~/nixpkgs]$ strings result/bin/.hare-wrapped | grep -P '/nix/store/.*/(aarch64|riscv64)'

/nix/store/<hash>/bin/aarch64-unknown-linux-gnu-as
/nix/store/<hash>/bin/aarch64-unknown-linux-gnu-cc
/nix/store/<hash>/bin/aarch64-unknown-linux-gnu-ld
/nix/store/<hash>/bin/riscv64-unknown-linux-gnu-as
/nix/store/<hash>/bin/riscv64-unknown-linux-gnu-cc
/nix/store/<hash>/bin/riscv64-unknown-linux-gnu-ld


```
