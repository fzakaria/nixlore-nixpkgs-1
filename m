From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Fix FreeBSD native stdenv again
Date: Fri, 14 Mar 2025 19:38:30 +0000
Message-ID: <389733.rc1996173230@nixpkgs.nixlore.dev>
In-Reply-To: <389733.rc1996156905@nixpkgs.nixlore.dev>
References: <389733@nixpkgs.nixlore.dev> <389733.rc1996156905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389733#discussion_r1996173230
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

Where if not auto-patchelf? The problem is that patchelf strips the path to libc under the assumption that the linker already knows that path, but it doesn't. Copied from DMs for completeness: it occurs to me now that this is maybe fixable without --keep-libc by copying instead of linking ld.so into the libc path, but idk what the fallout of that would be. it might not even work because the paths could be baked in at build time.
