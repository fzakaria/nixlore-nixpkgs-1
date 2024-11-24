From: "max06" <max06@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/installer: Allow setting a password on cmdline for pxe boot
Date: Sun, 24 Nov 2024 21:38:59 +0000
Message-ID: <358722.rc1855544135@nixpkgs.nixlore.dev>
In-Reply-To: <358722.rc1855488942@nixpkgs.nixlore.dev>
References: <358722@nixpkgs.nixlore.dev> <358722.rc1855488942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358722#discussion_r1855544135
X-GitHub-Login: max06
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/netboot/netboot.nix b/nixos/modules/installer/netboot/netboot.nix
> @@ -141,6 +141,17 @@ with lib;
> [...]
>          touch /etc/NIXOS
>          ${config.nix.package}/bin/nix-env -p /nix/var/nix/profiles/system --set /run/current-system
> +
> +        # Set password for user nixos if specified on cmdline
> +        # Allows using nixos-anywhere in headless environments
> +        for o in $(</proc/cmdline); do
> +          case "$o" in
> +            live.nixos.passwd=*)

An attacker altering the response still makes no difference if it's a password or a hash. Needless to say an attacker in the position to run a pxe server (he needs control over the dhcp server as well for that) doesn't need a nixos netboot image to do harm. But I get your point with the cleartext password in the nix store. 

No, not forgotten. Just adding the test scenario. Pushing my current state though for your feedback.
