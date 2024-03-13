From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] usbsdmux: install udev rules
Date: Wed, 13 Mar 2024 13:22:19 +0000
Message-ID: <295599.rc1523251962@nixpkgs.nixlore.dev>
In-Reply-To: <295599.patch.2ee63edf18ae@nixpkgs.nixlore.dev>
References: <295599@nixpkgs.nixlore.dev> <295599.patch.2ee63edf18ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295599#discussion_r1523251962
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/usbsdmux/default.nix b/pkgs/development/tools/misc/usbsdmux/default.nix
> @@ -9,9 +9,20 @@ python3Packages.buildPythonApplication rec {
>      sha256 = "sha256-OtGgToDGUr6pBu9+LS/DxaYw/9+Pd6jPhxVDAM22HB4=";
>    };
>  
> +  # Remove the wrong GROUP=plugdev.
> +  # The udev rule already has TAG+="uaccess", which is sufficient.
> +  postPatch = ''
> +    substituteInPlace contrib/udev/99-usbsdmux.rules \
> +      --replace 'TAG+="uaccess", GROUP="plugdev"' 'TAG+="uaccess"'

```suggestion
      --replace-fail 'TAG+="uaccess", GROUP="plugdev"' 'TAG+="uaccess"'
```
lets set this right away to not add a new warning and fail when this no longer matches
