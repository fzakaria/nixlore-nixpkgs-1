From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uutils-coreutils: 0.0.30 -> 0.1.0
Date: Tue, 27 May 2025 22:42:30 +0000
Message-ID: <410674.rc2110431432@nixpkgs.nixlore.dev>
In-Reply-To: <410674.rc2108916361@nixpkgs.nixlore.dev>
References: <410674@nixpkgs.nixlore.dev> <410674.rc2108916361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410674#discussion_r2110431432
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uu/uutils-coreutils/package.nix b/pkgs/by-name/uu/uutils-coreutils/package.nix
> @@ -39,11 +54,22 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>        "INSTALLDIR_MAN=${placeholder "out"}/share/man/man1"
>      ]
>      ++ lib.optionals (prefix != null) [ "PROG_PREFIX=${prefix}" ]
>      ++ lib.optionals buildMulticallBinary [ "MULTICALL=y" ];
>  
> +  env =
> +    { }
> +    // lib.optionalAttrs (selinuxSupport && stdenv.hostPlatform.isLinux) {

I personally don't feel strongly about that, but I don't think we should circumvent the formatter by adding unneeded empty sets/lists.
Also, this is the very first time that I see this being done in nixpkgs.

I took the liberty of removing them to stick to the more consensual style.
I hope it's fine for you.

IIRC the formatting team is aware of this problem and is testing some solutions.
