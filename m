From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xen: refactor dom0 configuration
Date: Wed, 18 Sep 2024 19:48:12 +0000
Message-ID: <324911.rc1765622454@nixpkgs.nixlore.dev>
In-Reply-To: <324911.patch.9e5f77a3e27f@nixpkgs.nixlore.dev>
References: <324911@nixpkgs.nixlore.dev> <324911.patch.9e5f77a3e27f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324911#discussion_r1765622454
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/xen-dom0.nix b/nixos/modules/virtualisation/xen-dom0.nix
> @@ -7,148 +7,276 @@
> [...]
> +    efi = {
> +      bootBuilderFlag = lib.options.mkOption {
> +        type = lib.types.enum [
> +          "--release"
> +          "--report"
> +          "--debug"
> +          "--quiet"
> +        ];

Since the script is not intended to be called directly (right?), I would prefer to drop the `--`s here and maybe rename it to `bootBuilderVerbosity` or similar. Then the script could also drop the `--`s from its parsing. The fact that it’s passed as a flag feels like a bit of an implementation detail.
