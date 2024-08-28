From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zig: commonify & bootstrap
Date: Wed, 28 Aug 2024 09:55:11 +0000
Message-ID: <331011.rc1734365738@nixpkgs.nixlore.dev>
In-Reply-To: <331011.patch.2ca29c56efb8@nixpkgs.nixlore.dev>
References: <331011@nixpkgs.nixlore.dev> <331011.patch.2ca29c56efb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331011#discussion_r1734365738
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zig/generic.nix b/pkgs/development/compilers/zig/generic.nix
> @@ -1,91 +1,140 @@
> [...]
> -    maintainers = with lib.maintainers; [ andrewrk ] ++ lib.teams.zig.members;
> -    mainProgram = "zig";
> -    platforms = lib.platforms.unix;
> -  };
> -} // removeAttrs args [ "hash" ])
> +
> +    patches =
> +      args.patches or [ ]

```suggestion
      args.patches
```
that default is already in the args
