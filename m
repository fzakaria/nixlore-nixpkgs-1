From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenvAdapters.useLibsFrom: use targetStdenv.cc.override
Date: Wed, 17 Jan 2024 21:18:28 +0000
Message-ID: <281371.rc1456496055@nixpkgs.nixlore.dev>
In-Reply-To: <281371.patch.e871fcf85965@nixpkgs.nixlore.dev>
References: <281371@nixpkgs.nixlore.dev> <281371.patch.e871fcf85965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281371#discussion_r1456496055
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

Should we do this, or should we add another passthru? I'm uncomfortable with relying on `optionalString` not enforcing types
