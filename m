From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixosTests.networking: refactor and add NetworkManager support
Date: Fri, 29 Mar 2024 00:26:45 +0000
Message-ID: <292472.rc1543884016@nixpkgs.nixlore.dev>
In-Reply-To: <292472.patch.8612ed1ee9be@nixpkgs.nixlore.dev>
References: <292472@nixpkgs.nixlore.dev> <292472.patch.8612ed1ee9be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292472#discussion_r1543884016
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
> @@ -454,8 +436,28 @@ in
> [...]
> +    (mkRenamedOptionModule
> +      [ "networking" "networkmanager" "useDnsmasq" ]
> +      [ "networking" "networkmanager" "dns" ]
> +    )
> +    (mkRemovedOptionModule [ "networking" "networkmanager" "extraConfig" ] ''
> +      This option was removed in favour of `networking.networkmanager.settings`,
> +      this was done because settings now exepcts nix-code equivilant to the ini
> +      and allows for overriding other settings.

```suggestion
      which accepts structured nix-code equivalent to the ini
      and allows for overriding settings.
```
