From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd-boot: use unique path for devicetree blob
Date: Sat, 24 Aug 2024 19:14:08 +0000
Message-ID: <336263.rc1730100353@nixpkgs.nixlore.dev>
In-Reply-To: <336263.patch.05aefd6f05d1@nixpkgs.nixlore.dev>
References: <336263@nixpkgs.nixlore.dev> <336263.patch.05aefd6f05d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336263#discussion_r1730100353
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
> @@ -148,12 +152,11 @@ def bootspec_from_json(bootspec_json: dict[str, Any]) -> BootSpec:
> [...]
>  
>  def copy_from_file(file: str, dry_run: bool = False) -> str:
> -    store_file_path = os.path.realpath(file)
> -    suffix = os.path.basename(store_file_path)
> -    store_dir = os.path.basename(os.path.dirname(store_file_path))
> -    efi_file_path = f"{NIXOS_DIR}/{store_dir}-{suffix}.efi"
> +    store_file_path = Path(os.path.realpath(file))
> +    store_subdir = next(iter(set(store_dir.parts) ^ set(store_file_path.parts)))

After a bit of discussion on matrix, seems like this line needs some attention, as sets are not ordered.
