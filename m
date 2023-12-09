From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: init boot counting
Date: Sat, 09 Dec 2023 23:06:27 +0000
Message-ID: <273062.rc1421606753@nixpkgs.nixlore.dev>
In-Reply-To: <273062.patch.eb435897a6de@nixpkgs.nixlore.dev>
References: <273062@nixpkgs.nixlore.dev> <273062.patch.eb435897a6de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273062#discussion_r1421606753
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
> @@ -189,30 +269,19 @@ def get_generations(profile: str | None = None) -> list[SystemIdentifier]:
> [...]
> -        try:
> -            gen_number = int(rex_generation.sub(r"\1", path))
> -        except ValueError:
> -            continue
> -        if not (prof, gen_number, None) in gens:
> -            os.unlink(path)
> +    for entry in entries:
> +        if not (entry.profile, entry.generation_number, None) in gens:

```suggestion
        if (entry.profile, entry.generation_number, None) not in gens:
```
