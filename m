From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zig: commonify & bootstrap
Date: Thu, 29 Aug 2024 15:50:51 +0000
Message-ID: <331011.rc1736552830@nixpkgs.nixlore.dev>
In-Reply-To: <331011.rc1734365738@nixpkgs.nixlore.dev>
References: <331011@nixpkgs.nixlore.dev> <331011.rc1734365738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331011#discussion_r1736552830
X-GitHub-Login: RossComputerGuy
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

Looks like this breaks eval and causes this error:
```
       error: attribute 'patches' missing

       at /ofborg/checkout/1/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/ofborg-evaluator-4/pkgs/development/compilers/zig/generic.nix:36:7:

           35|     patches =
           36|       args.patches
             |       ^
           37|       ++ lib.optionals (lib.versions.majorMinor finalAttrs.version == "0.9") [
```
