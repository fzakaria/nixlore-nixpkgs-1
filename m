From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkgs/top-level: make package sets composable (platform override approach)
Date: Sat, 08 Feb 2025 13:29:43 +0000
Message-ID: <380342.rc1947814488@nixpkgs.nixlore.dev>
In-Reply-To: <380342.rc1947772692@nixpkgs.nixlore.dev>
References: <380342@nixpkgs.nixlore.dev> <380342.rc1947772692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380342#discussion_r1947814488
X-GitHub-Login: wolfgangwalther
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

> I'm wondering if it's better to use [`makeOverridable`](https://nixos.org/manual/nixpkgs/unstable/#sec-lib-makeOverridable), rather than rolling our own impl here?

So the docs for that say:

> This utility only makes sense for functions that accept an argument set and return an attribute set.

Since we accept a bare string as argument as well, would this be a problem?
