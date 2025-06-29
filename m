From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] networkmanager: drop hard dependency on openconnect and cleanup plugin handling
Date: Sun, 29 Jun 2025 16:36:37 +0000
Message-ID: <421042.rc2173824679@nixpkgs.nixlore.dev>
In-Reply-To: <421042.patch.312015eaafbc@nixpkgs.nixlore.dev>
References: <421042@nixpkgs.nixlore.dev> <421042.patch.312015eaafbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421042#discussion_r2173824679
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
> @@ -523,6 +512,9 @@ in
>        [ "networking" "networkmanager" "fccUnlockScripts" ]
>        [ "networking" "modemmanager" "fccUnlockScripts" ]
>      )
> +    (mkRemovedOptionModule [ "network" "networkmanager" "enableStrongSwan" ]
> +      "This option was removed. Pass `pkgs.networkmanager_strongswan` into `networking.networkmanager.plugins` instead."

```suggestion
      "Pass `pkgs.networkmanager_strongswan` into `networking.networkmanager.plugins` instead."
```
Otherwise that part would duplicated https://github.com/NixOS/nixpkgs/blob/dcc4da22e1bf5ed04220e7c5ddaa80abc0dee646/lib/modules.nix#L1497
