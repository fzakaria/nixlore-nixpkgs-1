From: "FriedrichAltheide" <FriedrichAltheide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: fix symlink to guest additions iso
Date: Thu, 02 May 2024 09:19:43 +0000
Message-ID: <306592.rc1587324976@nixpkgs.nixlore.dev>
In-Reply-To: <306592.patch.331d80d9e534@nixpkgs.nixlore.dev>
References: <306592@nixpkgs.nixlore.dev> <306592.patch.331d80d9e534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306592#discussion_r1587324976
X-GitHub-Login: FriedrichAltheide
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

Does the meta description work together with fetchurl?
