From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildDotnetModule: add `finalAttrs` support
Date: Thu, 01 Aug 2024 00:58:41 +0000
Message-ID: <331398.rc1699256436@nixpkgs.nixlore.dev>
In-Reply-To: <331398.patch.79d26048de8e@nixpkgs.nixlore.dev>
References: <331398@nixpkgs.nixlore.dev> <331398.patch.79d26048de8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331398#discussion_r1699256436
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/build-dotnet-module/default.nix b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
> @@ -13,210 +13,221 @@
> [...]
> -})
> +  fnOrAttrs:
> +    stdenvNoCC.mkDerivation (finalAttrs:
> +      let
> +        _args =
> +          if builtins.isFunction fnOrAttrs
> +          then fnOrAttrs finalAttrs
> +          else fnOrAttrs;

Would it make sense for the `finalAttrs` passed to the supplied fn to be different from the `finalAttrs` from the underlying `mkDerivation`?

To put this another way, is it confusing for the dotnet-specific arguments to _not_ be present in the `finalAttrs` seen by calling packages?

I wonder if this should be doing something like `fnOrAttrs (_args // finalAttrs)`, although I'm not sure that would be lazy enough to avoid infinite recursion...
