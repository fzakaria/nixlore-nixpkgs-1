From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildFHSEnv, steam: various fixes
Date: Tue, 12 Dec 2023 00:55:15 +0000
Message-ID: <273068.rc1423280775@nixpkgs.nixlore.dev>
In-Reply-To: <273068.rc1422885351@nixpkgs.nixlore.dev>
References: <273068@nixpkgs.nixlore.dev> <273068.rc1422885351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273068#discussion_r1423280775
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/steam/fhsenv.nix b/pkgs/games/steam/fhsenv.nix
> @@ -279,7 +293,8 @@ in buildFHSEnv rec {
>      exec steam ${extraArgs} "$@"
>    '';
>  
> -  inherit extraBwrapArgs;
> +  extraBwrapArgs = extraBwrapArgs-modified;
> +  extraPreBwrapCmds = extraPreBwrapCmds-modified;

Ah, I see the problem. The usual solution to this is the `args@` pattern or `finalAttrs` pattern. Not sure the latter would work here without unreasonable effort.

```suggestion
  extraBwrapArgs = "..." + args.extraBwrapArgs;
  extraPreBwrapCmds = "..." + args.extraPreBwrapCmds;
```
