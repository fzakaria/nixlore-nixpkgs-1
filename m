From: "npulidomateo" <npulidomateo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] typora: fix
Date: Thu, 05 Dec 2024 22:36:17 +0000
Message-ID: <362036.rc1872251693@nixpkgs.nixlore.dev>
In-Reply-To: <362036.patch.debfc9f3bb91@nixpkgs.nixlore.dev>
References: <362036@nixpkgs.nixlore.dev> <362036.patch.debfc9f3bb91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362036#discussion_r1872251693
X-GitHub-Login: npulidomateo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typora/package.nix b/pkgs/by-name/ty/typora/package.nix
> @@ -73,7 +75,22 @@ let
> [...]
> +    text = ''
> +      #!${stdenv.shell}
> +      XDG_CONFIG_HOME=''${XDG_CONFIG_HOME:-~/.config}
> +
> +      if [ -f "$XDG_CONFIG_HOME/typora-flags.conf" ]; then
> +        TYPORA_USER_FLAGS="$(sed 's/#.*//' "$XDG_CONFIG_HOME/typora-flags.conf" | tr '\n' ' ')"
> +      fi
> +

We could add here:

```
mkdir -p $XDG_CONFIG_HOME/Typora/typora-dictionaries
chmod u+w $XDG_CONFIG_HOME/Typora/typora-dictionaries
```
