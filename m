From: "lzcunt" <lzcunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/limine: init module
Date: Wed, 05 Mar 2025 09:07:40 +0000
Message-ID: <386368.rc1980984518@nixpkgs.nixlore.dev>
In-Reply-To: <386368.patch.12779dc09152@nixpkgs.nixlore.dev>
References: <386368@nixpkgs.nixlore.dev> <386368.patch.12779dc09152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386368#discussion_r1980984518
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/limine/limine-install.py b/nixos/modules/system/boot/loader/limine/limine-install.py
> @@ -0,0 +1,413 @@
> [...]
> +        dest_file = f'{package_id}-{suffix}'
> +        dest_path = os.path.join(limine_dir, target, dest_file)
> +
> +        if not os.path.exists(dest_path):
> +            copy_file(path, dest_path)
> +
> +        path_with_prefix = os.path.join('/limine', target, dest_file)
> +        result = f'boot()://{path_with_prefix}'

```suggestion
        result = f'boot():{path_with_prefix}'
```
Likely another remnant from the old config format, this one seemingly doesn't affect anything however in the new config format, a single `/` is enough.
