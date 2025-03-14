From: "artemist" <artemist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Fix FreeBSD native stdenv again
Date: Fri, 14 Mar 2025 19:47:08 +0000
Message-ID: <389733.rc1996183386@nixpkgs.nixlore.dev>
In-Reply-To: <389733.rc1996156905@nixpkgs.nixlore.dev>
References: <389733@nixpkgs.nixlore.dev> <389733.rc1996156905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389733#discussion_r1996183386
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/auto-patchelf.sh b/pkgs/build-support/setup-hooks/auto-patchelf.sh
> @@ -59,6 +59,13 @@ autoPatchelf() {
>      concatTo patchelfFlagsArray patchelfFlags
>      concatTo autoPatchelfFlagsArray autoPatchelfFlags
>  
> +    # shellcheck disable=SC2195
> +    case "@hostPlatform@" in
> +        *freebsd*|*openbsd*)
> +            autoPatchelfFlagsArray+=( --keep-libc )

I was talking about changing the default for `keep_libc` in the [auto-patchelf python script](https://github.com/NixOS/nixpkgs/blob/ea2abe305f961b3628aecc55730e11eee0e39c13/pkgs/by-name/au/auto-patchelf/source/auto-patchelf.py), not [the hook](https://github.com/NixOS/nixpkgs/blob/ea2abe305f961b3628aecc55730e11eee0e39c13/pkgs/build-support/setup-hooks/auto-patchelf.sh). The actual [patchelf program](https://github.com/nixos/patchelf) written in C++ does not know about libc at all, so this change has to happen in either the hook or the python script
