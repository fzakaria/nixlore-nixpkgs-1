From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildFHSEnv, steam: various fixes
Date: Mon, 11 Dec 2023 17:44:59 +0000
Message-ID: <273068.rc1422885351@nixpkgs.nixlore.dev>
In-Reply-To: <273068.patch.0913b535e04c@nixpkgs.nixlore.dev>
References: <273068@nixpkgs.nixlore.dev> <273068.patch.0913b535e04c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273068#discussion_r1422885351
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

Could probably just inline these, couldn't we?
