From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/installer: Allow setting a password on cmdline for pxe boot
Date: Sun, 24 Nov 2024 22:00:03 +0000
Message-ID: <358722.rc1855550379@nixpkgs.nixlore.dev>
In-Reply-To: <358722.rc1855548211@nixpkgs.nixlore.dev>
References: <358722@nixpkgs.nixlore.dev> <358722.rc1855548211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358722#discussion_r1855550379
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/netboot/netboot.nix b/nixos/modules/installer/netboot/netboot.nix
> @@ -141,6 +141,21 @@ with lib;
> [...]
> +
> +        # Set password for user nixos if specified on cmdline
> +        # Allows using nixos-anywhere in headless environments
> +        for o in $(</proc/cmdline); do
> +          case "$o" in
> +            live.nixos.passwordHash=*)
> +              set -- $(IFS==; echo $o)
> +              sed -i "s/nixos::/nixos:$2:/" /etc/shadow

Never mind. postBootCommands is run after the activation phase.
