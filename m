From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/{nix-gc, nix-optimise}: allow dates to be a list or str
Date: Sun, 18 May 2025 10:28:08 +0000
Message-ID: <405219.rc2094470854@nixpkgs.nixlore.dev>
In-Reply-To: <405219.patch.4f053b60ae26@nixpkgs.nixlore.dev>
References: <405219@nixpkgs.nixlore.dev> <405219.patch.4f053b60ae26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405219#discussion_r2094470854
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nix-gc.nix b/nixos/modules/services/misc/nix-gc.nix
> @@ -19,7 +19,7 @@ in
>        };
>  
>        dates = lib.mkOption {
> -        type = lib.types.singleLineStr;
> +        type = with lib.types; either singleLineStr (listOf str);
>          default = "03:15";

Can we do something like

```suggestion
        apply = lib.toList;
        default = "03:15";
```
