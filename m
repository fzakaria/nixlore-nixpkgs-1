From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openmpi: fix build on darwin
Date: Wed, 07 Aug 2024 15:07:37 +0000
Message-ID: <332983.rc1707216247@nixpkgs.nixlore.dev>
In-Reply-To: <332983.rc1707091616@nixpkgs.nixlore.dev>
References: <332983@nixpkgs.nixlore.dev> <332983.rc1707091616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332983#discussion_r1707216247
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openmpi/default.nix b/pkgs/development/libraries/openmpi/default.nix
> @@ -131,7 +129,12 @@ stdenv.mkDerivation (finalAttrs: {
>      (lib.withFeatureAs fabricSupport "ofi" (lib.getDev libfabric))
>      # The flag --without-ofi-libdir is not supported from some reason, so we
>      # don't use lib.withFeatureAs
> -  ] ++ lib.optionals fabricSupport [ "--with-ofi-libdir=${lib.getLib libfabric}/lib" ];
> +  ] ++ lib.optional fabricSupport "--with-ofi-libdir=${lib.getLib libfabric}/lib"
> +    # The pmix flags should only be set when pmix is used
> +    ++ lib.optionals stdenv.isLinux [
> +    "--with-pmix=${lib.getDev pmix}"

> > Perhaps we should just try to enable pmix for all platforms?
> 
> What would be the benefit? pmix requires tight integration with a workload manager. That is already difficult enough to achieve on Linux. Why would we add the extra maintenance effort if it is a niche (if any at all) application on non-Linux.

The benefit would be that you'd handle all platforms consistently. If there will be a bug in the future with `pmix` only on 1 platform, you'd notice that and be able to focus on that when building `pmix`, and not when building a `openmpi`. Also, it'd be easier to apply patches to `pmix` when it is not a submodule. Note how they simply use a git submodule for pmix:

https://github.com/open-mpi/ompi/tree/v5.0.3/3rd-party
