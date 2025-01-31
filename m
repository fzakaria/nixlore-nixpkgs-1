From: "devurandom" <devurandom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bmputil: init at 0.1.3
Date: Fri, 31 Jan 2025 15:54:51 +0000
Message-ID: <367176.rc1937529867@nixpkgs.nixlore.dev>
In-Reply-To: <367176.rc1899177124@nixpkgs.nixlore.dev>
References: <367176@nixpkgs.nixlore.dev> <367176.rc1899177124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367176#discussion_r1937529867
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bm/bmputil/50-blackmagic.conf b/pkgs/by-name/bm/bmputil/50-blackmagic.conf
> @@ -0,0 +1 @@
> +SUBSYSTEMS=="usb", ATTRS{idVendor}=="1d50", ATTRS{idProduct}=="6018", GROUP="plugdev", MODE="0666"

> Looking at it, looks like we should install all the udev rules found inside `driver/` then

Should that happen in https://github.com/NixOS/nixpkgs/blob/4816ad8b09d05f9c21141b65aef5f672679960c3/pkgs/by-name/bl/blackmagic/package.nix instead of here?

> looks like you should install either the `plugdev` or the `uucp` variant, depending on your distro — NixOS appears to use the former, although I think the newer `uaccess` method might work

That's based on https://github.com/blackmagic-debug/blackmagic/blob/0261585f930364391b5aa8bb83637b726e84986a/driver/README.md, right?
