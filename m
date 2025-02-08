From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkgs/top-level: make package sets composable (platform override approach)
Date: Sat, 08 Feb 2025 12:38:46 +0000
Message-ID: <380342.rc1947720782@nixpkgs.nixlore.dev>
In-Reply-To: <380342.patch.acbabb9bdece@nixpkgs.nixlore.dev>
References: <380342@nixpkgs.nixlore.dev> <380342.patch.acbabb9bdece@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380342#discussion_r1947720782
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
> +        );

We don't really _need_ a `_type` tag if we assume that `override` will never be manually supplied by an end-user.

```suggestion
        override = allArgs.override or (
          newArgs: elaborate (allArgs // newArgs)
        );
```

Whether this is better or not, I'm unsure. Just putting the idea out there for discussion.
