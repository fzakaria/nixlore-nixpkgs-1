From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bat: fix settings type handling
Date: Sun, 23 Mar 2025 22:31:04 +0000
Message-ID: <392495.rc2009275365@nixpkgs.nixlore.dev>
In-Reply-To: <392495.patch.010f3eadf9cb@nixpkgs.nixlore.dev>
References: <392495@nixpkgs.nixlore.dev> <392495.patch.010f3eadf9cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392495#discussion_r2009275365
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/bat.nix b/nixos/modules/programs/bat.nix
> @@ -26,6 +27,15 @@ let
> [...]
>    inherit (settingsFormat) generate type;
>  
> +  recursiveToString =
> +    value:
> +    if isList value then
> +      map recursiveToString value
> +    else if isBool value then
> +      if value then "true" else "false"

```suggestion
      boolToString value
```
