From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-networkd: add NFTSet related options
Date: Wed, 07 Aug 2024 23:57:54 +0000
Message-ID: <332777.rc1708145381@nixpkgs.nixlore.dev>
In-Reply-To: <332777.patch.c5cd3c2bc399@nixpkgs.nixlore.dev>
References: <332777@nixpkgs.nixlore.dev> <332777.patch.c5cd3c2bc399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332777#discussion_r1708145381
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-networkd-nftset.nix b/nixos/tests/systemd-networkd-nftset.nix
> @@ -0,0 +1,132 @@
> +# This tests systemd-networkd NFTSet option. The interface's statically
> +# configured address is added to an nft set, and the DHCP configured address is
> +# added to another. The sets are used by one rule that blocks connections to
> +# the static address, and one rule that blocks connections to the DHCP address.
> +# It is tested that the expected connections succeed or fail from another host.
> +import ./make-test-python.nix (

The manual specifies a different way of defining tests, based on `runTest` instead of importing this.
See https://nixos.org/manual/nixos/stable/#sec-call-nixos-test-in-nixos
