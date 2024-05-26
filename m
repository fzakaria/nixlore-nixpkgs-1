From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] busybox-sandbox-shell: replace pkgsStatic with useMusl
Date: Sun, 26 May 2024 15:57:18 +0000
Message-ID: <314845.rc1615254321@nixpkgs.nixlore.dev>
In-Reply-To: <314845.patch.11472f0d1b10@nixpkgs.nixlore.dev>
References: <314845@nixpkgs.nixlore.dev> <314845.patch.11472f0d1b10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314845#discussion_r1615254321
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/busybox/sandbox-shell.nix b/pkgs/os-specific/linux/busybox/sandbox-shell.nix
> @@ -1,9 +1,16 @@
> [...]
>    enableStatic = true;
>    enableMinimal = true;
> +
> +  useMusl =
> +    # We could probably switch to `glibc.static` for GNU hosts. But historically
> +    # we've linked it against `musl` and it has the added benefit of significantly
> +    # bringing down the binary size.
> +    stdenv.hostPlatform.isGnu && lib.meta.availableOn stdenv.hostPlatform musl;

Should this check for `glibc` instead? I think `isGNU` only implies the GCC compiler. Clang will also link against glibc.
