From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.jaxlib: fix #282184 and migrate to cuda redist packages
Date: Wed, 14 Feb 2024 20:12:52 +0000
Message-ID: <288857.rc1490006534@nixpkgs.nixlore.dev>
In-Reply-To: <288857.patch.1e239b3ae211@nixpkgs.nixlore.dev>
References: <288857@nixpkgs.nixlore.dev> <288857.patch.1e239b3ae211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288857#discussion_r1490006534
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaxlib/default.nix b/pkgs/development/python-modules/jaxlib/default.nix
> @@ -204,40 +213,60 @@ let
>  
>      removeRulesCC = false;
>  
> -    GCC_HOST_COMPILER_PREFIX = lib.optionalString cudaSupport "${cudatoolkit_cc_joined}/bin";
> -    GCC_HOST_COMPILER_PATH = lib.optionalString cudaSupport "${cudatoolkit_cc_joined}/bin/gcc";
> +    GCC_HOST_COMPILER_PREFIX = lib.optionalString cudaSupport "${backend_cc_joined}/bin";
> +    GCC_HOST_COMPILER_PATH = lib.optionalString cudaSupport "${backend_cc_joined}/bin/gcc";

Since touching anyway, consider maybe adding the `targetPrefix` in a separate commit (grep nixpkgs for examples). Ok to ignore bc out of scope
