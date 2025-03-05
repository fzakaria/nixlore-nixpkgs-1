From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/limine: init module
Date: Wed, 05 Mar 2025 18:15:55 +0000
Message-ID: <386368.rc1981930556@nixpkgs.nixlore.dev>
In-Reply-To: <386368.patch.12779dc09152@nixpkgs.nixlore.dev>
References: <386368@nixpkgs.nixlore.dev> <386368.patch.12779dc09152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386368#discussion_r1981930556
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/limine/limine-install.py b/nixos/modules/system/boot/loader/limine/limine-install.py
> @@ -0,0 +1,407 @@
> [...]
> +    suffix = os.path.basename(path)
> +    dest_file = f'{package_id}-{suffix}'
> +    dest_path = os.path.join(limine_dir, target, dest_file)
> +
> +    if not os.path.exists(dest_path):
> +        copy_file(path, dest_path)
> +
> +    path_with_prefix = os.path.join('/limine', target, dest_file)

os.path.join shouldn't require a leading delimiter or does it?
