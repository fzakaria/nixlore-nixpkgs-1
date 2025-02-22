From: "youwen5" <youwen5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] signal-desktop(aarch64-linux): 7.36.0 -> 7.46.0-1 from COPR
Date: Sat, 22 Feb 2025 07:06:19 +0000
Message-ID: <384032.rc1966460468@nixpkgs.nixlore.dev>
In-Reply-To: <384032.patch.bc560856f159@nixpkgs.nixlore.dev>
References: <384032@nixpkgs.nixlore.dev> <384032.patch.bc560856f159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384032#discussion_r1966460468
X-GitHub-Login: youwen5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/signal-desktop/signal-desktop-aarch64.nix b/pkgs/by-name/si/signal-desktop/signal-desktop-aarch64.nix
> @@ -1,8 +1,16 @@
> [...]
> -  version = "7.36.0";
> -  url = "https://github.com/0mniteck/Signal-Desktop-Mobian/raw/${version}/builds/release/signal-desktop_${version}_arm64.deb";
> -  hash = "sha256-nmAqFDw35pdZg5tiq9MUlqXnbRLRkSOX9SWhccnE2Xw=";
> +  libdir = "usr/lib64/${pname}";
> +  bindir = "usr/bin";
> +  extractPkg = ''
> +    mkdir -p $out
> +    rpm2cpio $downloadedFile | cpio -imvdD"$out"

`libarchive` actually understands `rpm` files so we don't need `rpm`, you can replace this with:

```suggestion
    bsdtar -xf "$downloadedFile" -C "$out"
```
It looks like nixpkgs has a package called `rpmextract` which is designed for this use case, but it still uses `rpm2cpio` under the hood which is [obsolete](https://man7.org/linux/man-pages/man8/rpm2cpio.8.html) as per the man page.
