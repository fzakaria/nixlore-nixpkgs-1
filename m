From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] networkmanager: drop hard dependency on openconnect and cleanup plugin handling
Date: Mon, 30 Jun 2025 11:49:46 +0000
Message-ID: <421042.rc2174888259@nixpkgs.nixlore.dev>
In-Reply-To: <421042.patch.312015eaafbc@nixpkgs.nixlore.dev>
References: <421042@nixpkgs.nixlore.dev> <421042.patch.312015eaafbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421042#discussion_r2174888259
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
> @@ -523,6 +522,16 @@ in
>        [ "networking" "networkmanager" "fccUnlockScripts" ]
>        [ "networking" "modemmanager" "fccUnlockScripts" ]
>      )
> +    (mkRemovedOptionModule [
> +      "networking"
> +      "networkmanager"
> +      "enableStrongSwan"
> +    ] "Pass `pkgs.networkmanager_strongswan` into `networking.networkmanager.plugins` instead.")

```suggestion
    ] "Pass `pkgs.networkmanager-strongswan` into `networking.networkmanager.plugins` instead.")
```
