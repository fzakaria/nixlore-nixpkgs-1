From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uutils-coreutils: 0.0.30 -> 0.1.0
Date: Tue, 27 May 2025 11:50:04 +0000
Message-ID: <410674.rc2108980109@nixpkgs.nixlore.dev>
In-Reply-To: <410674.rc2108916361@nixpkgs.nixlore.dev>
References: <410674@nixpkgs.nixlore.dev> <410674.rc2108916361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410674#discussion_r2108980109
X-GitHub-Login: r-vdp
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

This minimises future diffs. It's used in many expressions in nixpkgs.
I don't mind removing it if you feel really strongly about it though.
