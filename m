From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openmpi: fix build on darwin
Date: Wed, 07 Aug 2024 15:50:16 +0000
Message-ID: <332983.rc1707315575@nixpkgs.nixlore.dev>
In-Reply-To: <332983.rc1707091616@nixpkgs.nixlore.dev>
References: <332983@nixpkgs.nixlore.dev> <332983.rc1707091616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332983#discussion_r1707315575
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

> > You know it builds with both, because they are the same
> 
> What I actually meant is: does openmpi build the internal pmix if no `--with-pmix` is specified or is it simply disabled on darwin per default?

I suspect that if `--with-pmix` is not specified, they simply use the bundled pmix. Perhaps @nim65s could share with us the build log and we will be more sure.
