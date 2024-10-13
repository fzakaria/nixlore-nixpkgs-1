From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] librealsense: add udev rules
Date: Sun, 13 Oct 2024 17:15:03 +0000
Message-ID: <348173.rc1798465201@nixpkgs.nixlore.dev>
In-Reply-To: <348173.patch.964bb6b56835@nixpkgs.nixlore.dev>
References: <348173@nixpkgs.nixlore.dev> <348173.patch.964bb6b56835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348173#discussion_r1798465201
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/librealsense/default.nix b/pkgs/development/libraries/librealsense/default.nix
> @@ -80,8 +80,13 @@ stdenv.mkDerivation rec {
> [...]
>      --replace-fail "\''${_IMPORT_PREFIX}/include" "$dev/include"
> -  '' + lib.optionalString enablePython  ''
> +  '' + lib.optionalString enablePython ''
>      cp ../wrappers/python/pyrealsense2/__init__.py $out/${pythonPackages.python.sitePackages}/pyrealsense2
> +  '' + ''
> +    # install udev rules
> +    # based on scripts/setup_udev_rules.sh
> +    install -Dm644 -t $out/lib/udev/rules.d/ ../config/99-realsense-libusb.rules

Looking at the installed files, there are references to FHS path like `/bin/bash` and `/usr/local/bin/usb-R200-in_udev` and also expects `rs_ipu6_d457_bind.sh` on `PATH` so this will not be enough.
