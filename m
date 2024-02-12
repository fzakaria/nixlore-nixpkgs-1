From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luksroot: allow extra activation commands for complex storage layering cases
Date: Mon, 12 Feb 2024 18:41:02 +0000
Message-ID: <281895.rc1486613932@nixpkgs.nixlore.dev>
In-Reply-To: <281895.rc1480081506@nixpkgs.nixlore.dev>
References: <281895@nixpkgs.nixlore.dev> <281895.rc1480081506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281895#discussion_r1486613932
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
> @@ -860,6 +863,20 @@ in
>              });
>            };
>  
> +          activationCommands = mkOption {
> +            type = types.lines;
> +            default = "";
> +            example = ''
> +              integritysetup open /dev/sda integ-left

Good catch, I've just double-checked my actual usage and it referred to `integritysetup` by the full Nix store path:
```
      $${cryptsetup}/bin/integritysetup -v open /dev/sda integ-left
      $${cryptsetup}/bin/integritysetup -v open /dev/sdb integ-right
      $${systemd}/bin/udevadm trigger /dev/md126
      $${systemd}/bin/udevadm settle
```
