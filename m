From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: init boot counting
Date: Sat, 09 Dec 2023 22:54:01 +0000
Message-ID: <273062.rc1421605600@nixpkgs.nixlore.dev>
In-Reply-To: <273062.patch.eb435897a6de@nixpkgs.nixlore.dev>
References: <273062@nixpkgs.nixlore.dev> <273062.patch.eb435897a6de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273062#discussion_r1421605600
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
> @@ -120,7 +189,7 @@ def copy_from_file(file: str, dry_run: bool = False) -> str:
>      return efi_file_path
>  
>  def write_entry(profile: str | None, generation: int, specialisation: str | None,
> -                machine_id: str, bootspec: BootSpec, current: bool) -> None:
> +                machine_id: str, bootspec: BootSpec, entries: Generator[Entry, None, None], current: bool) -> None:

```suggestion
                machine_id: str, bootspec: BootSpec, entries: Iterable[Entry], current: bool) -> None:
```
