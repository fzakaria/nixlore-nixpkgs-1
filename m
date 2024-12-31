From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bmputil: init at 0.1.3
Date: Tue, 31 Dec 2024 08:53:10 +0000
Message-ID: <367176.rc1899993236@nixpkgs.nixlore.dev>
In-Reply-To: <367176.rc1899177124@nixpkgs.nixlore.dev>
References: <367176@nixpkgs.nixlore.dev> <367176.rc1899177124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367176#discussion_r1899993236
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bm/bmputil/50-blackmagic.conf b/pkgs/by-name/bm/bmputil/50-blackmagic.conf
> @@ -0,0 +1 @@
> +SUBSYSTEMS=="usb", ATTRS{idVendor}=="1d50", ATTRS{idProduct}=="6018", GROUP="plugdev", MODE="0666"

Looking at it, looks like we should install all the udev rules found inside `driver/` then

(EDIT: looks like you should install *either* the `plugdev` or the `uucp` variant, depending on your distro — NixOS appears to use the former, although I think the newer `uaccess` method might work)
