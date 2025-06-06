From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/refind: init module
Date: Fri, 06 Jun 2025 14:34:14 +0000
Message-ID: <414394.rc2132316150@nixpkgs.nixlore.dev>
In-Reply-To: <414394.rc2131749047@nixpkgs.nixlore.dev>
References: <414394@nixpkgs.nixlore.dev> <414394.rc2131749047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414394#discussion_r2132316150
X-GitHub-Login: RossComputerGuy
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

Afaik that's a limitation on the UEFI implementation. You need to load ext4 drivers before loading the boot partition. If your boot partition is ext4 and your drivers are inside it, can't really load it.
