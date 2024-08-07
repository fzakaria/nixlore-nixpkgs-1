From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openmpi: fix build on darwin
Date: Wed, 07 Aug 2024 15:44:29 +0000
Message-ID: <332983.rc1707303185@nixpkgs.nixlore.dev>
In-Reply-To: <332983.rc1707091616@nixpkgs.nixlore.dev>
References: <332983@nixpkgs.nixlore.dev> <332983.rc1707091616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332983#discussion_r1707303185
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

> To be honest, I can not see that benefit. For me this just means more maintenance effort, to make sure this also builds on darwin.

You are making sure it also builds fine on Darwin when you are building `openmpi` on Darwin, because you are building it from the submodule.

> ... (where it is not even needed). Do we know if openmpi even builds with the internal pmix on Darwin?

You know it builds with both, because they are the same - up to minor mismatches between the `pmix` release _we_ build, and the one that was used as the submodule when `openmpi` was released.
