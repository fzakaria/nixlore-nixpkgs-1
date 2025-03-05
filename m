From: "lzcunt" <lzcunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/limine: init module
Date: Wed, 05 Mar 2025 09:04:32 +0000
Message-ID: <386368.rc1980979501@nixpkgs.nixlore.dev>
In-Reply-To: <386368.patch.12779dc09152@nixpkgs.nixlore.dev>
References: <386368@nixpkgs.nixlore.dev> <386368.patch.12779dc09152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386368#discussion_r1980979501
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/limine/limine-install.py b/nixos/modules/system/boot/loader/limine/limine-install.py
> @@ -0,0 +1,411 @@
> [...]
> +    return fs_type.startswith('vfat')
> +
> +
> +def get_copied_path_uri(path: str, target: str) -> str:
> +    result = ''
> +
> +    if can_use_direct_paths:
> +        result = f'uuid://{root_fs_uuid}{path}'

This is using the old limine config format's paths.
```suggestion
        result = f'uuid({root_fs_uuid}):{path}'
```
This code path should be tested
