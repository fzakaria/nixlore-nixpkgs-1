From: "lzcunt" <lzcunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/limine: Fix reading generations for primary profile and specialisations
Date: Wed, 19 Mar 2025 13:10:54 +0000
Message-ID: <391210.rc2003295306@nixpkgs.nixlore.dev>
In-Reply-To: <391210.patch.9ed29c65a47a@nixpkgs.nixlore.dev>
References: <391210@nixpkgs.nixlore.dev> <391210.patch.9ed29c65a47a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391210#discussion_r2003295306
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/limine/limine-install.py b/nixos/modules/system/boot/loader/limine/limine-install.py
> @@ -169,8 +171,8 @@ def generate_config_entry(profile: str, gen: str) -> str:
>      boot_spec = bootjson_to_bootspec(boot_json)
>  
>      entry = config_entry(2, boot_spec, f'Generation {gen}', time)
> -    for spec in boot_spec.specialisations:
> -        entry += config_entry(2, boot_spec, f'Generation {gen}, Specialisation {spec}', str(time))
> +    for spec, spec_boot_spec in boot_spec.specialisations:

I get `ValueError: too many values to unpack (expected 2)`  here.
```suggestion
    for spec, spec_boot_spec in boot_spec.specialisations.items():
```
I believe this (or something similar) should fix it.
