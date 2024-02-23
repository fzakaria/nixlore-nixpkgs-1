From: "hcsch" <hcsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pipewire: add configPackages options
Date: Fri, 23 Feb 2024 07:17:05 +0000
Message-ID: <282377.rc1500279552@nixpkgs.nixlore.dev>
In-Reply-To: <282377.rc1500273691@nixpkgs.nixlore.dev>
References: <282377@nixpkgs.nixlore.dev> <282377.rc1500273691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282377#discussion_r1500279552
X-GitHub-Login: hcsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/pipewire/wireplumber.nix b/nixos/modules/services/desktops/pipewire/wireplumber.nix
> @@ -23,51 +23,102 @@ in
> [...]
> -        message = "Using Wireplumber conflicts with hsphfpd, as it provides the same functionality. `hardware.bluetooth.hsphfpd.enable` needs be set to false";
> -      }
> -    ];
> +      configPackages = lib.mkOption {
> +        type = lib.types.listOf lib.types.package;
> +        default = [ ];
> +        description = lib.mdDoc ''
> +          List of packages that provide wireplumber configuration, in the form of

Do you think having an additional commit to fix the pre-existing capitalisation typos would be good? Otherwise I'll just fix the ones I made and rebase. Sorry by the way, for the descriptions having turned out a bit messy
