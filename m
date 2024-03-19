From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenvAdapters.useLibsFrom: use targetStdenv.cc.override
Date: Tue, 19 Mar 2024 22:04:55 +0000
Message-ID: <281371.rc1531174155@nixpkgs.nixlore.dev>
In-Reply-To: <281371.patch.e871fcf85965@nixpkgs.nixlore.dev>
References: <281371@nixpkgs.nixlore.dev> <281371.patch.e871fcf85965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281371#discussion_r1531174155
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
> @@ -245,6 +246,11 @@ rec {
>           * wrapper instead? */
>          cc = targetStdenv.cc.cc;
>  
> +        /* NOTE: We must provide coreutils explicitly so that wrapCCWith
> +         * doesn't take it from pkgs, which is pkgsHostTarget, because it
> +         * would fail to run on the buildPlatform when cross-compiling. */
> +        coreutils = targetStdenv.cc.coreutils_bin;

It just occurred to me that instead of calling `wrapCCWith` directly we could assume that `targetStdenv.cc` is already a wrapper, and then we could take `targetStdenv.cc.override` with the same arguments (then we don't have to specify coreutils/binutils)
