From: "programmerlexi" <programmerlexi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] limine-install: cleanup, improve type hinting
Date: Sat, 14 Jun 2025 11:51:07 +0000
Message-ID: <416188.rc2146860671@nixpkgs.nixlore.dev>
In-Reply-To: <416188.patch.0423def88a8e@nixpkgs.nixlore.dev>
References: <416188@nixpkgs.nixlore.dev> <416188.patch.0423def88a8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416188#discussion_r2146860671
X-GitHub-Login: programmerlexi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/limine/limine-install.py b/nixos/modules/system/boot/loader/limine/limine-install.py
> @@ -457,24 +452,24 @@ def install_bootloader() -> None:
> [...]
>  
>          if device == 'nodev':
>              print("note: boot.loader.limine.biosSupport is set, but device is set to nodev, only the stage 2 bootloader will be installed.", file=sys.stderr)
>              return
> -        else:
> -            limine_deploy_args = [limine_binary, 'bios-install', device]
> +
> +        limine_deploy_args: list[str] = [limine_binary, 'bios-install', device]

```suggestion
        limine_deploy_args: List[str] = [limine_binary, 'bios-install', device]
```
