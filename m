From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luksroot: allow extra activation commands for complex storage layering cases
Date: Tue, 06 Feb 2024 15:56:00 +0000
Message-ID: <281895.rc1480079944@nixpkgs.nixlore.dev>
In-Reply-To: <281895.patch.bdc0171eee35@nixpkgs.nixlore.dev>
References: <281895@nixpkgs.nixlore.dev> <281895.patch.bdc0171eee35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281895#discussion_r1480079944
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
> @@ -860,6 +863,20 @@ in
> [...]
>  
> +          activationCommands = mkOption {
> +            type = types.lines;
> +            default = "";
> +            example = ''
> +              integritysetup open /dev/sda integ-left
> +              integritysetup open /dev/sdb integ-right
> +              $${systemd}/bin/udevadm trigger /dev/md126

Is systems being copied correct to the initramfs like that? I am not sure.
