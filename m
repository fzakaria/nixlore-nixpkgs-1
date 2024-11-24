From: "max06" <max06@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/installer: Allow setting a password on cmdline for pxe boot
Date: Sun, 24 Nov 2024 21:07:15 +0000
Message-ID: <358722.rc1855538217@nixpkgs.nixlore.dev>
In-Reply-To: <358722.rc1855488942@nixpkgs.nixlore.dev>
References: <358722@nixpkgs.nixlore.dev> <358722.rc1855488942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358722#discussion_r1855538217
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

I'm not sure if I get your points:
- non-local intercept: Possible, but unlikely. While the image component are loaded from the web, the kernel arguments are set by the handling pxe server, in the local network. An attacker in that position has already won.
- Hash instead of password makes no difference in security terms. An attacker can easily set a password hash instead of a password. 

Re asking the pxe server for the password: I added `live.nixos.passwordHash` as second option. It has priority over password. Also I changed the script to not allow password-changes (with both options) if there is already a password set, eg in custom images. And just for common unterstanding: This password is only for the live system and does not persist in an installation done from there.

Please let me know if I missed something!

---

Fun fact: I asked an LLM about a simple script for this (because I was interested in it's output). It refused to help until I changed the query to "update password for user x" instead of root. Definitely no chance AI takes over my job 🤣
