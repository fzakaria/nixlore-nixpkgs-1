From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bluez: 5.70 -> 5.71
Date: Mon, 01 Jan 2024 19:47:52 +0000
Message-ID: <277321.rc1439076823@nixpkgs.nixlore.dev>
In-Reply-To: <277321.patch.af69d4ac9603@nixpkgs.nixlore.dev>
References: <277321@nixpkgs.nixlore.dev> <277321.patch.af69d4ac9603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277321#discussion_r1439076823
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/bluez/package.nix b/pkgs/by-name/bl/bluez/package.nix
> @@ -0,0 +1,157 @@
> [...]
> +    ln -s /etc/bluetooth/main.conf $out/etc/bluetooth/main.conf
> +
> +    # https://github.com/NixOS/nixpkgs/issues/204418
> +    ln -s /etc/bluetooth/input.conf $out/etc/bluetooth/input.conf
> +    ln -s /etc/bluetooth/network.conf $out/etc/bluetooth/network.conf
> +
> +    # Add missing tools, ref https://git.archlinux.org/svntogit/packages.git/tree/trunk/PKGBUILD?h=packages/bluez
> +    for files in `find tools/ -type f -perm -755`; do

```suggestion
    for files in $(find tools/ -type f -perm -755); do
```
shellcheck would complain about the legacy ticks
