From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] kdePackages: Frameworks 6.14 -> 6.15, Plasma 6.3.5 -> 6.4
Date: Wed, 21 May 2025 12:18:55 +0000
Message-ID: <407400.rc2100143883@nixpkgs.nixlore.dev>
In-Reply-To: <407400.patch.a3d359ccd683@nixpkgs.nixlore.dev>
References: <407400@nixpkgs.nixlore.dev> <407400.patch.a3d359ccd683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407400#discussion_r2100143883
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktop-managers/plasma6.nix b/nixos/modules/services/desktop-managers/plasma6.nix
> @@ -339,8 +341,32 @@ in
> [...]
> +        owner = "root";
> +        group = "root";
> +        capabilities = "cap_net_raw+ep";
> +        source = "${pkgs.kdePackages.libksysguard}/libexec/ksysguard/ksgrd_network_helper";
> +      };
>      };
>  
> +    # Recommended by upstream

but that doesn't really work on nixos anyway 😅 

```
 ➜ sudo timedatectl set-ntp true
Failed to set ntp: Changing system settings via systemd is not supported on NixOS.
```

```
 ➜ sudo timedatectl set-timezone true
Failed to set time zone: Changing timezone via systemd is not supported when it is set in NixOS configuration.
```

And I think the sample generated config already has a timezone of Europe/Amsterdam hinting people really hard to correct it.
