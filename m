From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/{nix-gc, nix-optimise}: allow dates to be a list or str
Date: Sun, 18 May 2025 10:29:23 +0000
Message-ID: <405219.rc2094471087@nixpkgs.nixlore.dev>
In-Reply-To: <405219.patch.57d05a1cbe43@nixpkgs.nixlore.dev>
References: <405219@nixpkgs.nixlore.dev> <405219.patch.57d05a1cbe43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405219#discussion_r2094471087
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nix-optimise.nix b/nixos/modules/services/misc/nix-optimise.nix
> @@ -15,7 +15,7 @@ in
>  
>        dates = lib.mkOption {
>          default = [ "03:45" ];
> -        type = with lib.types; listOf str;
> +        type = with lib.types; either singleLineStr (listOf str);
>          description = ''

Same as above, can we do something like

```suggestion
        apply = lib.toList;
        description = ''
```
