From: "lzcunt" <lzcunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/limine: init module
Date: Mon, 03 Mar 2025 18:12:16 +0000
Message-ID: <386368.rc1977962528@nixpkgs.nixlore.dev>
In-Reply-To: <386368.patch.12779dc09152@nixpkgs.nixlore.dev>
References: <386368@nixpkgs.nixlore.dev> <386368.patch.12779dc09152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386368#discussion_r1977962528
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/limine/limine-install.py b/nixos/modules/system/boot/loader/limine/limine-install.py
> @@ -0,0 +1,378 @@
> [...]
> +    elif mount_point == '/boot':
> +      boot_fs = fs
> +
> +  is_root_fs_type_ok = is_fs_type_supported(root_fs['fsType'])
> +  is_root_fs_encrypted = is_encrypted(root_fs['device'])
> +  can_use_direct_paths = config('useStorePaths') and is_root_fs_type_ok and not is_root_fs_encrypted
> +
> +  if config('canTouchEfiVariables'):

This still checks canTouchEfiVariables instead of installEfi
