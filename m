From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luksroot: allow extra activation commands for complex storage layering cases
Date: Mon, 12 Feb 2024 18:36:30 +0000
Message-ID: <281895.rc1486609323@nixpkgs.nixlore.dev>
In-Reply-To: <281895.rc1480079944@nixpkgs.nixlore.dev>
References: <281895@nixpkgs.nixlore.dev> <281895.rc1480079944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281895#discussion_r1486609323
X-GitHub-Login: deepfire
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

@SuperSandro2000, I wasn't sure myself, but it worked when I actually used it.
