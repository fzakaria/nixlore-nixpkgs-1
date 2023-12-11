From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildFHSEnv, steam: various fixes
Date: Mon, 11 Dec 2023 23:49:48 +0000
Message-ID: <273068.rc1423246411@nixpkgs.nixlore.dev>
In-Reply-To: <273068.rc1422885351@nixpkgs.nixlore.dev>
References: <273068@nixpkgs.nixlore.dev> <273068.rc1422885351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273068#discussion_r1423246411
X-GitHub-Login: tejing1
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

Nope. The attrset is a `rec`, so that would create infinite recursion because the variable names were shadowed. Like I said, it's a lexical scoping minefield trying to do this reasonably. I don't like this, either, I just don't know how to do it better... :frowning:
