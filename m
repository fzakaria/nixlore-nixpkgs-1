From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hare: embed paths for cross-compilation toolchains
Date: Sun, 17 Dec 2023 23:50:39 +0000
Message-ID: <274565.rc1429314597@nixpkgs.nixlore.dev>
In-Reply-To: <274565.rc1429282193@nixpkgs.nixlore.dev>
References: <274565@nixpkgs.nixlore.dev> <274565.rc1429282193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274565#discussion_r1429314597
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hare/cross-compilation-tests.nix b/pkgs/by-name/ha/hare/cross-compilation-tests.nix
> @@ -0,0 +1,36 @@
> [...]
> +      case "$a" in
> +        "x86_64") printf -- 'x86-64' ;;
> +        "riscv64") printf -- 'UCB RISC-V' ;;
> +        "aarch64") printf -- 'ARM aarch64' ;;
> +        *) ;;
> +      esac
> +    )"
> +    ${fileBin} "$outbin" | grep "^$outbin:.*,[[:space:]]*$filearch,"

I see. Going to change the tests to use `stdenv.hostPlatform.emulator` and change the `Hare` code to check the architecture inside of it using [os::machine](https://docs.harelang.org/os#machine).
