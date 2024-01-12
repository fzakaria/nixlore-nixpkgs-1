From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] cudaPackages.backendStdenv.cc: gccForLibs
Date: Fri, 12 Jan 2024 01:51:18 +0000
Message-ID: <275947.rc1449683643@nixpkgs.nixlore.dev>
In-Reply-To: <275947.patch.e6e279913c70@nixpkgs.nixlore.dev>
References: <275947@nixpkgs.nixlore.dev> <275947.patch.e6e279913c70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275947#discussion_r1449683643
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
> @@ -234,6 +234,30 @@ rec {
> [...]
>  
> +  useLibsFrom = modelStdenv: targetStdenv:
> +    let
> +      ccForLibs = modelStdenv.cc.cc;
> +      cc = pkgs.wrapCCWith {
> +        /* NOTE: cc.cc is the unwrapped compiler. Should we respect the old
> +         * wrapper instead? */
> +        cc = targetStdenv.cc.cc;

This is the part I was asking about in https://matrix.to/#/%23stdenv%3Anixos.org/%24jhoyDDs4_NDkhlkmBihy57cv9OSaRkg8zO17cTbr5-0?via=someonex.net&via=matrix.org&via=kde.org&via=matrix.mit.edu
