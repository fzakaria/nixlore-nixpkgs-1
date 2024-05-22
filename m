From: "FireyFly" <FireyFly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.strings: deprecate lib.strings.{head,tail}
Date: Wed, 22 May 2024 07:28:57 +0000
Message-ID: <313144.rc1609439132@nixpkgs.nixlore.dev>
In-Reply-To: <313144.rc1609161070@nixpkgs.nixlore.dev>
References: <313144@nixpkgs.nixlore.dev> <313144.rc1609161070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313144#discussion_r1609439132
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

Ah, I pulled it out because the main attrset is `rec` and already uses `head`/`tail` a few times but we can change the couple uses to explicit `builtins.{head,tail}` in the file
