From: "lzcunt" <lzcunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] limine: Fix build
Date: Thu, 20 Feb 2025 18:55:06 +0000
Message-ID: <377696.rc1964177396@nixpkgs.nixlore.dev>
In-Reply-To: <377696.patch.66e76afcd011@nixpkgs.nixlore.dev>
References: <377696@nixpkgs.nixlore.dev> <377696.patch.66e76afcd011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377696#discussion_r1964177396
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/limine/package.nix b/pkgs/by-name/li/limine/package.nix
> @@ -47,7 +47,13 @@ let
> [...]
>        if targets == [ ] then [ stdenv.hostPlatform.parsed.cpu.name ] else targets
> -    );
> +    )
> +    ++ [
> +      "TOOLCHAIN_FOR_TARGET=llvm"
> +      # `clang` on `PATH` has to be unwrapped, but *a* wrapped clang
> +      # still needs to be available
> +      "CC=${stdenv.cc}/bin/clang"

`pkgsCross.*.limine` doesn't build because those clang executables are prefixed by the target triple, e.g. `/bin/riscv64-unknown-linux-gnu-clang`
```suggestion
      "CC=${lib.getExe stdenv.cc}"
```
I believe this change would also allow us to build the host tools with gcc too - with questionable usefulness. Sorry for the late review
