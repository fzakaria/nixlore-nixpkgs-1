From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/vpp: init module
Date: Thu, 12 Dec 2024 21:28:29 +0000
Message-ID: <347797.rc1882910209@nixpkgs.nixlore.dev>
In-Reply-To: <347797.patch.35af73d1d942@nixpkgs.nixlore.dev>
References: <347797@nixpkgs.nixlore.dev> <347797.patch.35af73d1d942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347797#discussion_r1882910209
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/vpp.nix b/nixos/tests/vpp.nix
> @@ -0,0 +1,132 @@
> [...]
> +          ];
> +
> +          # Disable netdevs so VPP can take over them
> +          networking.useDHCP = false;
> +          networking.interfaces = lib.mkForce { };
> +
> +          # install igb_uio driver
> +          boot.extraModulePackages = with config.boot.kernelPackages; [ dpdk-kmods ];

Same deal as L10
