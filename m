From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] usb-modeswitch: fix udevadm verify issues
Date: Wed, 07 May 2025 10:57:40 +0000
Message-ID: <404386.rc2077365816@nixpkgs.nixlore.dev>
In-Reply-To: <404386.rc2077240898@nixpkgs.nixlore.dev>
References: <404386@nixpkgs.nixlore.dev> <404386.rc2077240898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404386#discussion_r2077365816
X-GitHub-Login: r-vdp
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

AFAIK, that's never useful, since udev rules are comma separated and don't have any fixed fields, so there is no reason to want to include an empty entry in the rule. But I'm not an authority on the topic either.

Having upstream fix this would of course be better. But it seems that there is no repo for this project, only a forum...
