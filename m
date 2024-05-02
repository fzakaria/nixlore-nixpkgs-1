From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: fix symlink to guest additions iso
Date: Thu, 02 May 2024 15:03:22 +0000
Message-ID: <306592.rc1587802922@nixpkgs.nixlore.dev>
In-Reply-To: <306592.rc1587324976@nixpkgs.nixlore.dev>
References: <306592@nixpkgs.nixlore.dev> <306592.rc1587324976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306592#discussion_r1587802922
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/virtualbox/guest-additions-iso/default.nix b/pkgs/applications/virtualization/virtualbox/guest-additions-iso/default.nix
> @@ -1,22 +1,11 @@
> [...]
> -  buildCommand = ''
> -    mkdir -p $out
> -    cp $src $out/
> -  '';
> -
> +fetchurl {
> +  url = "http://download.virtualbox.org/virtualbox/${version}/VBoxGuestAdditions_${version}.iso";
> +  sha256 = "0efbcb9bf4722cb19292ae00eba29587432e918d3b1f70905deb70f7cf78e8ce";

Yes, actually, it explictely [accepts the `meta` argument](https://github.com/NixOS/nixpkgs/blob/5c24cf2f0a12ad855f444c30b2421d044120c66f/pkgs/build-support/fetchurl/default.nix#L100), then [passes it to `mkDerivation`](https://github.com/NixOS/nixpkgs/blob/5c24cf2f0a12ad855f444c30b2421d044120c66f/pkgs/build-support/fetchurl/default.nix#L188).
