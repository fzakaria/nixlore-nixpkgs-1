From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkgs/top-level: make package sets composable (platform override approach)
Date: Sat, 08 Feb 2025 13:02:27 +0000
Message-ID: <380342.rc1947772692@nixpkgs.nixlore.dev>
In-Reply-To: <380342.patch.acbabb9bdece@nixpkgs.nixlore.dev>
References: <380342@nixpkgs.nixlore.dev> <380342.patch.acbabb9bdece@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380342#discussion_r1947772692
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -421,6 +421,11 @@ let
>            isNoStdTarget =
>              any (t: hasInfix t final.rust.rustcTarget) ["-none" "nvptx" "switch" "-uefi"];
>          };
> +      } // {
> +        _type = "platform";
> +        override = if allArgs._type or null == "platform" then allArgs.override else (
> +          newArgs: elaborate (allArgs // newArgs)

I'm wondering if it's better to use [`makeOverridable`](https://nixos.org/manual/nixpkgs/unstable/#sec-lib-makeOverridable), rather than rolling our own impl here?

Doing so would:

1. Allow access to `override.__functionArgs`
2. Allow more flexible usage (call `override` with either attrs or function)

One possible disadvantage is that it adds the `overrideDerivation` attr, which I don't think we really need? It probably does no harm, but I guess we could `removeAttrs` it or refactor `makeOverridable` to allow _not_ adding `overrideDerivation`?

Example `makeOverridableWith` impl
```nix
makeOverridable = makeOverridableWith { };
makeOverridableWith =
{
    withOverride ? true,
    withOverrideDerivation ? true,
  }:
  fn:
  # let ... in
  result
  // lib.optionalAttrs withOverride {
    override = overrideArgs;
  }
  // lib.optionalAttrs withOverrideDerivation {
    overrideDerivation = fdrv: overrideResult (x: overrideDerivation x fdrv);
  }
  // lib.optionalAttrs (result ? overrideAttrs) {
    overrideAttrs = fdrv: overrideResult (x: x.overrideAttrs fdrv);
  };
```
