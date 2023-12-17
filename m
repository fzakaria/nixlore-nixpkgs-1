From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hare: embed paths for cross-compilation toolchains
Date: Sun, 17 Dec 2023 21:46:57 +0000
Message-ID: <274565.rc1429282193@nixpkgs.nixlore.dev>
In-Reply-To: <274565.patch.3ff0cd726331@nixpkgs.nixlore.dev>
References: <274565@nixpkgs.nixlore.dev> <274565.patch.3ff0cd726331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274565#discussion_r1429282193
X-GitHub-Login: uninsane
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

it may be more reliable to run the file in an emulator (`${stdenv.hostPlatform.emulator buildPackages} "$outbin" | grep ...`) and compare the output. that would guard against failure modes like hare using the correct standard library but the wrong assembler. this assumes all these platforms have emulators though (i haven't confirmed).
