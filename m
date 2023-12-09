From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: init boot counting
Date: Sat, 09 Dec 2023 22:55:44 +0000
Message-ID: <273062.rc1421605787@nixpkgs.nixlore.dev>
In-Reply-To: <273062.patch.eb435897a6de@nixpkgs.nixlore.dev>
References: <273062@nixpkgs.nixlore.dev> <273062.patch.eb435897a6de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273062#discussion_r1421605787
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
> @@ -143,28 +212,39 @@ def write_entry(profile: str | None, generation: int, specialisation: str | None
> [...]
> +                          initrd=initrd,
> +                          kernel_params=kernel_params,
> +                          machine_id=machine_id,
> +                          description=f"{bootspec.label}, built on {build_date}")
> +    counters = "+@bootCountingTrials@" if "@bootCounting@" else ""
> +    entry = Entry(profile, generation, specialisation, counters, current)
> +    for entry_on_disk in entries:
> +        if entry == entry_on_disk:

```suggestion
        if entry != entry_on_disk: continue
```
