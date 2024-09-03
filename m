From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hwinfo: use more up-to-date pci.ids / usb.ids
Date: Tue, 03 Sep 2024 10:35:19 +0000
Message-ID: <339225.rc1741830299@nixpkgs.nixlore.dev>
In-Reply-To: <339225.patch.d686ba03db74@nixpkgs.nixlore.dev>
References: <339225@nixpkgs.nixlore.dev> <339225.patch.d686ba03db74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339225#discussion_r1741830299
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hw/hwinfo/package.nix b/pkgs/by-name/hw/hwinfo/package.nix
> @@ -56,13 +64,26 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    "LIBDIR=/lib"
> -    "HWINFO_VERSION=${finalAttrs.version}"
> -  ];
> +  # The pci/usb ids in hwinfo are ancient. We can get a more up-to-date list simply by copying from systemd
> +  preBuild = ''
> +    # since we don't have .git, we cannot run this.
> +    rm git2log
> +    # taken from https://github.com/openSUSE/hwinfo/blob/c87f449f1d4882c71b0a1e6dc80638224a5baeed/src/ids/update_pci_usb

Does this comment belong to line 78 ?
