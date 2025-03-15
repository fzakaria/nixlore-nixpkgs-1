From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Fix FreeBSD native stdenv again
Date: Sat, 15 Mar 2025 06:52:52 +0000
Message-ID: <389733.rc1996622271@nixpkgs.nixlore.dev>
In-Reply-To: <389733.rc1996156905@nixpkgs.nixlore.dev>
References: <389733@nixpkgs.nixlore.dev> <389733.rc1996156905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389733#discussion_r1996622271
X-GitHub-Login: rhelmot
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

I ended up reverting the hook patch and patching the python script. I do think this is better, thanks for the suggestion.
