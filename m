From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openmpi: fix build on darwin
Date: Wed, 07 Aug 2024 14:45:41 +0000
Message-ID: <332983.rc1707161126@nixpkgs.nixlore.dev>
In-Reply-To: <332983.rc1707091616@nixpkgs.nixlore.dev>
References: <332983@nixpkgs.nixlore.dev> <332983.rc1707091616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332983#discussion_r1707161126
X-GitHub-Login: markuskowa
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

This is the help text from configure:
```
  --with-pmix(=DIR)       Build pmix support. DIR can take one of three
                          values: "internal", "external", or a valid directory
                          name. "internal" forces Open MPI to use its internal
                          copy of pmix. "external" forces Open MPI to use an
                          external installation of pmix. Supplying a valid
                          directory name also forces Open MPI to use an
                          external installation of pmix, and adds DIR/include,
                          DIR/lib, and DIR/lib64 to the search path for
                          headers and libraries. Note that Open MPI no longer
                          supports --without-pmix. If no argument is
                          specified, Open MPI will search default locations
                          for pmix and fall back to an internal version if one
                          is not found.
  --with-pmix-libdir=DIR  Search for pmix libraries in DIR. Should only be
                          used if an external copy of pmix is being used.
```

I would not request to build pmix at all on non-Linux, but let openmpi's internal defaults decide if it wants to build it or not.
