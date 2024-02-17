From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luksroot: allow extra activation commands for complex storage layering cases
Date: Sat, 17 Feb 2024 21:17:43 +0000
Message-ID: <281895.rc1493408845@nixpkgs.nixlore.dev>
In-Reply-To: <281895.rc1480081506@nixpkgs.nixlore.dev>
References: <281895@nixpkgs.nixlore.dev> <281895.rc1480081506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281895#discussion_r1493408845
X-GitHub-Login: SuperSandro2000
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

> Are you referring to some evaluation-time automated check for the shell snippet validity?

Some scripts are run through bash -n (or whatever the argument to check for valid syntax was) or shellcheck, to make sure they don't immediately fail when being executed.
