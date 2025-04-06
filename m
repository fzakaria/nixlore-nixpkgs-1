From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/config/sysctl: set options from nested set, as they become available
Date: Sun, 06 Apr 2025 20:39:02 +0000
Message-ID: <392127.rc2030264447@nixpkgs.nixlore.dev>
In-Reply-To: <392127.rc2027520405@nixpkgs.nixlore.dev>
References: <392127@nixpkgs.nixlore.dev> <392127.rc2027520405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392127#discussion_r2030264447
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/sysctl.nix b/nixos/modules/config/sysctl.nix
> @@ -1,85 +1,634 @@
> [...]
> +    };
>    };
> 
>    config = {
> +    systemd = {
> +      paths =
> +        {
> +          "nixos-sysctl@" = {

> When I proposed https://github.com/NixOS/nixpkgs/pull/391329 for dealing with sysfs, I initially used a unified configuration to be applied once with systemd-tmpfiles during system startup (or after configuration change), but people specifically complained about the inability of that approach to apply values for options not available immediately, noting that boot.kernel.sysctl has the same problem.

Yeah, not a fan of the systemd-tmpfiles approach either.

> Using udev rules allows for great flexibility, but udev rules are difficult to describe declaratively. Relying on path units allows us to just set the configured value when the path becomes available, without needing to reason about module or device node availability.

We don't have to magically do everything - I'm proposing to keep things simple. Keep using `systemd-sysctl`, and refer to the udev rule example in the upstream documentation where people really need to make sure things get applied as they appear. It doesn't have to magically just work out of the box, the additional complexity isn't worth it IMHO.
