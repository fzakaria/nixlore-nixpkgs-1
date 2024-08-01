From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildDotnetModule: add `finalAttrs` support
Date: Thu, 01 Aug 2024 01:10:29 +0000
Message-ID: <331398.rc1699262132@nixpkgs.nixlore.dev>
In-Reply-To: <331398.rc1699256436@nixpkgs.nixlore.dev>
References: <331398@nixpkgs.nixlore.dev> <331398.rc1699256436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331398#discussion_r1699262132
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

Sorry, I should probably be asleep so I'm struggling to make myself clear! :zzz: 

I mean that package maintainers would probably expect attrs that are passed to `buildDotnetModule` but not known to `mkDerivation` to be present in the `finalAttrs` they see in their package. Even if they're not present in the _underlying_ `finalAttrs` provided by `mkDerivation`?

I guess if we're only removing `"nugetDeps"` and if `mkDerivation` includes any arbitrary/unknown attrs in `finalAttrs` then this may be a non-issue currently though?
