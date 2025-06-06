From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/refind: init module
Date: Fri, 06 Jun 2025 08:23:03 +0000
Message-ID: <414394.rc2131749047@nixpkgs.nixlore.dev>
In-Reply-To: <414394.patch.779372437189@nixpkgs.nixlore.dev>
References: <414394@nixpkgs.nixlore.dev> <414394.patch.779372437189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414394#discussion_r2131749047
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/refind/refind-install.py b/nixos/modules/system/boot/loader/refind/refind-install.py
> @@ -0,0 +1,344 @@
> [...]
> +        if os.readlink(os.path.join('/dev/mapper', name)) == os.readlink(device):
> +            return True
> +
> +    return False
> +
> +
> +def is_fs_type_supported(fs_type: str) -> bool:
> +    return fs_type.startswith('vfat')

so just like limine, only `/boot` partition on `fat32` is supported? RIP ext4.
