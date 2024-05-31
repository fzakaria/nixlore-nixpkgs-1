From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] busybox-sandbox-shell: replace pkgsStatic with useMusl
Date: Fri, 31 May 2024 21:51:10 +0000
Message-ID: <314845.rc1622979430@nixpkgs.nixlore.dev>
In-Reply-To: <314845.rc1615213728@nixpkgs.nixlore.dev>
References: <314845@nixpkgs.nixlore.dev> <314845.rc1615213728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314845#discussion_r1622979430
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/busybox/sandbox-shell.nix b/pkgs/os-specific/linux/busybox/sandbox-shell.nix
> @@ -1,9 +1,15 @@
> [...]
>  busybox.override {
>    enableStatic = true;
>    enableMinimal = true;
> +
> +  useMusl =
> +    # GNU hosts use glibc which is difficult to statically link against.
> +    # Prefer musl if the host platform supports it.
> +    stdenv.hostPlatform.isGnu && lib.meta.availableOn stdenv.hostPlatform musl;

FWIW, linking against `glibc.static` is not even that bad, the binary is only around 1MB in size. The only issue is it references `glibc` and `libgcc` from the `/nix/store` because of string references to `zoneinfo`, `locale`, `gconv`, `ld.so.cache` and  `libgcc-*/lib/`.
