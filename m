From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenvAdapters.useLibsFrom: use targetStdenv.cc.override
Date: Tue, 19 Mar 2024 22:06:28 +0000
Message-ID: <281371.rc1531175846@nixpkgs.nixlore.dev>
In-Reply-To: <281371.rc1531174155@nixpkgs.nixlore.dev>
References: <281371@nixpkgs.nixlore.dev> <281371.rc1531174155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281371#discussion_r1531175846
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

It's not a great assumption but it might be better than what we do now (it's also safe for all instantiations without overlays?)
