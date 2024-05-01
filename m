From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] usbimager: fix usbimager.desktop
Date: Wed, 01 May 2024 16:14:59 +0000
Message-ID: <308113.rc1586469317@nixpkgs.nixlore.dev>
In-Reply-To: <308113.rc1585819842@nixpkgs.nixlore.dev>
References: <308113@nixpkgs.nixlore.dev> <308113.rc1585819842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308113#discussion_r1586469317
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/usbimager/default.nix b/pkgs/tools/misc/usbimager/default.nix
> @@ -29,6 +29,11 @@ stdenv.mkDerivation rec {
>        -e 's|install -m 2755 -g $(GRP)|install |g' Makefile
>    '';
>  
> +  postInstall = ''
> +    substituteInPlace $out/share/applications/usbimager.desktop \
> +      --replace-fail "Exec=/usr/bin/usbimager" "Exec=usbimager"
> +  '';

~~Could you give a reason on this?~~

Please revert this. See #308324
