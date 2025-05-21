From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/limine: don't modify boot order on bootloader update
Date: Wed, 21 May 2025 14:45:59 +0000
Message-ID: <409409.rc2100487720@nixpkgs.nixlore.dev>
In-Reply-To: <409409.patch.6e5cba592937@nixpkgs.nixlore.dev>
References: <409409@nixpkgs.nixlore.dev> <409409.patch.6e5cba592937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409409#discussion_r2100487720
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/limine/limine-install.py b/nixos/modules/system/boot/loader/limine/limine-install.py
> @@ -362,9 +362,15 @@ def main():
>                  efibootmgr = os.path.join(config('efiBootMgrPath'), 'bin', 'efibootmgr')
>                  efi_partition = find_mounted_device(config('efiMountPoint'))
>                  efi_disk = find_disk_device(efi_partition)
> +
> +                efibootmgr_output = subprocess.check_output([efibootmgr], stderr=subprocess.STDOUT, universal_newlines=True)
> +                create_flag = '-c'
> +                if matches := re.findall(r'Boot[0-9a-fA-F]{4} Limine', efibootmgr_output):
> +                    create_flag = '-C' # Don't change boot order

```suggestion
                efibootmgr_output = subprocess.check_output([efibootmgr], stderr=subprocess.STDOUT, universal_newlines=True)
                create_flag = '-c'
                # Check the output of `efibootmgr` to find if limine is already installed and present in the boot record
                if matches := re.findall(r'Boot[0-9a-fA-F]{4} Limine', efibootmgr_output):
                    create_flag = '-C' # if present, keep the same boot order
```

perhaps explain a bit :) just for future maintenance
