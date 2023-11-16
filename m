From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/slurm: use Type="simple" instead of "forking"
Date: Thu, 16 Nov 2023 22:36:53 +0000
Message-ID: <267936.rc1396448410@nixpkgs.nixlore.dev>
In-Reply-To: <267936.rc1396332658@nixpkgs.nixlore.dev>
References: <267936@nixpkgs.nixlore.dev> <267936.rc1396332658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267936#discussion_r1396448410
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/computing/slurm/slurm.nix b/nixos/modules/services/computing/slurm/slurm.nix
> @@ -369,41 +381,51 @@ in
> [...]
> +        RuntimeDirectoryMode = "0755";
> +        RuntimeDirectory = "slurm";
> +        Type = "simple";
>        };
>      };
>  
> -    systemd.tmpfiles.rules = mkIf cfg.client.enable [
> -      "d /var/spool/slurmd 755 root root -"

The nixos tests pass, but maybe I revert this.

The home directories are created by the activation script at this point, I think. After consulting with the "nixos contributions" chat, I see that the proper solution would be to use `StateDirectory`: https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#Implicit%20Dependencies. This option, however, only accepts relative paths, and creates the respective directories in `/var/lib`.

I think we should do the transition, but I do not want to bother with the deprecation at this point. I'll just recover the tmpfiles rule
