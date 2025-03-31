From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/vpp: init module
Date: Mon, 31 Mar 2025 04:50:50 +0000
Message-ID: <347797.rc2020408772@nixpkgs.nixlore.dev>
In-Reply-To: <347797.rc2009213672@nixpkgs.nixlore.dev>
References: <347797@nixpkgs.nixlore.dev> <347797.rc2009213672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347797#discussion_r2020408772
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/vpp.nix b/nixos/tests/vpp.nix
> @@ -0,0 +1,132 @@
> [...]
> +            2
> +          ];
> +
> +          # Disable netdevs so VPP can take over them
> +          networking.useDHCP = false;
> +          networking.interfaces = lib.mkForce { };
> +
> +          # install igb_uio driver

From my testing it seems like it, this is the only way I could make VPP work with it.
