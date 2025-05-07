From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] usb-modeswitch: fix udevadm verify issues
Date: Wed, 07 May 2025 09:38:22 +0000
Message-ID: <404386.rc2077240898@nixpkgs.nixlore.dev>
In-Reply-To: <404386.patch.c34acf686fdc@nixpkgs.nixlore.dev>
References: <404386@nixpkgs.nixlore.dev> <404386.patch.c34acf686fdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404386#discussion_r2077240898
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/us/usb-modeswitch/data.nix b/pkgs/by-name/us/usb-modeswitch/data.nix
> @@ -20,9 +20,15 @@ stdenv.mkDerivation rec {
> [...]
> +  postPatch =
> +    # bash
> +    ''
> +      substituteInPlace 40-usb_modeswitch.rules \
> +        --replace-fail "usb_modeswitch" "${usb-modeswitch}/lib/udev/usb_modeswitch"
> +
> +      # Fix issue reported by udevadm verify
> +      sed -i 's/,,/,/g' 40-usb_modeswitch.rules

Are we sure there isn't a situation in udev rules where a double "," is valid?
Might be preferable to match on a bit more text if it's a specific rule thats broken?
