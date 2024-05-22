From: "FireyFly" <FireyFly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.strings: deprecate lib.strings.{head,tail}
Date: Wed, 22 May 2024 09:33:10 +0000
Message-ID: <313144.rc1609626272@nixpkgs.nixlore.dev>
In-Reply-To: <313144.rc1609161070@nixpkgs.nixlore.dev>
References: <313144@nixpkgs.nixlore.dev> <313144.rc1609161070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313144#discussion_r1609626272
X-GitHub-Login: FireyFly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -1338,4 +1336,15 @@ rec {
> [...]
> -}
> +} // (
> +  let
> +    head_tail_warn_msg = name:
> +      ''
> +        lib.strings.${name} only supports lists; use lib.lists.${name} instead.
> +        The lib.strings.${name} alias is deprecated and will be removed after the NixOS 2024.11 release.
> +      '';

I moved it into the main `rec {}` attrset with exports and changed occurrences of `head`/`tail` in the file to use `builtins.{head,tail}` explicitly
