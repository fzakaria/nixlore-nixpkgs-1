From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildDotnetModule: add `finalAttrs` support
Date: Thu, 01 Aug 2024 01:04:34 +0000
Message-ID: <331398.rc1699259506@nixpkgs.nixlore.dev>
In-Reply-To: <331398.rc1699256436@nixpkgs.nixlore.dev>
References: <331398@nixpkgs.nixlore.dev> <331398.rc1699256436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331398#discussion_r1699259506
X-GitHub-Login: corngood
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

Are you thinking of `removeAttrs _args [ "nugetDeps" ]`?  As an aside: lots of other things _should_ be in that list, or passed in a separate attribute set or something.
