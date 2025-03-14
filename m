From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Fix FreeBSD native stdenv again
Date: Fri, 14 Mar 2025 19:31:00 +0000
Message-ID: <389733.rc1996162198@nixpkgs.nixlore.dev>
In-Reply-To: <389733.rc1996156905@nixpkgs.nixlore.dev>
References: <389733@nixpkgs.nixlore.dev> <389733.rc1996156905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389733#discussion_r1996162198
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

The libc rpath can be stripped out on Linux because ld.so is hardcoded to check within its derivation for libraries, but on platforms with libcMinimal as an input to libc, this won't work because ld.so is in a different derivation than libc and friends. I'll add this as an inline comment.
