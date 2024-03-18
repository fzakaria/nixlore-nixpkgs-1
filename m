From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel/common-config: enable a whole bunch of stuff
Date: Mon, 18 Mar 2024 18:00:25 +0000
Message-ID: <296867.rc1529019204@nixpkgs.nixlore.dev>
In-Reply-To: <296867.rc1529006857@nixpkgs.nixlore.dev>
References: <296867@nixpkgs.nixlore.dev> <296867.rc1529006857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296867#discussion_r1529019204
X-GitHub-Login: K900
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

They're enabled on x86-32 and armv7l, but I'm less confident about the other arches, and it's probably worth keeping them listed explicitly just to make sure they never get disabled quietly.
