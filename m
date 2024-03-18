From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel/common-config: enable a whole bunch of stuff
Date: Mon, 18 Mar 2024 17:50:05 +0000
Message-ID: <296867.rc1529006857@nixpkgs.nixlore.dev>
In-Reply-To: <296867.patch.f6dc8ef448e5@nixpkgs.nixlore.dev>
References: <296867@nixpkgs.nixlore.dev> <296867.patch.f6dc8ef448e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296867#discussion_r1529006857
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -136,6 +180,16 @@ let
> [...]
> +
> +      # Collect ECC errors and retire pages that fail too often
> +      RAS_CEC                   = yes;
> +    } // optionalAttrs (stdenv.is32bit) {
> +      # Enable access to the full memory range (aka PAE) on 32-bit architectures
> +      # This check isn't super accurate but it's close enough
> +      HIGHMEM                   = option yes;
> +      BOUNCE                    = option yes;

Do these even do anything? At least `BOUNCE` seems to be upstream default anyway if I understand the kconfig files correctly.
