From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.systems: deprecate `==` comparison between elaborated platforms
Date: Fri, 07 Feb 2025 18:34:19 +0000
Message-ID: <380005.rc1946993142@nixpkgs.nixlore.dev>
In-Reply-To: <380005.rc1946922313@nixpkgs.nixlore.dev>
References: <380005@nixpkgs.nixlore.dev> <380005.rc1946922313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380005#discussion_r1946993142
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/fonts/fontconfig.nix b/nixos/modules/config/fonts/fontconfig.nix
> @@ -58,7 +58,7 @@ let
>        <fontconfig>
> 
>          ${lib.concatStringsSep "\n" (map (font: "<dir>${font}</dir>") config.fonts.packages)}
> -        ${lib.optionalString (pkgs.stdenv.hostPlatform == pkgs.stdenv.buildPlatform) ''
> +        ${lib.optionalString (pkgs.stdenv.hostPlatform.equals pkgs.stdenv.buildPlatform) ''

I don't feel qualified to know when `canExecute` is more suitable than `equals`, and I can't think or a reasonable way to scale that judgement call across ~600 replacements.

But I'm happy to try and improve the treewide if you have any ideas for automating the replacement.

I guess I could change all matches to use `canExecute`, but IDK how I'd verify doing that didn't break anything.

Therefore I'm minded to **agree**: keep the treewide as simple as possible :grin:

Treewide methodology so far

For the changes so far, I used a regex to find each `[^ ]Platform ==` and then used vim's quickfix list to go through and confirm each one:
```
:cdo s/\(\<[^( ]\+Platform\) ==/\1.equals/cg
```
There were ~200matches for `==` and ~400 for `!=`.
