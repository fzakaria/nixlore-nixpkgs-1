From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/slurm: use Type="simple" instead of "forking"
Date: Thu, 16 Nov 2023 21:02:30 +0000
Message-ID: <267936.rc1396332658@nixpkgs.nixlore.dev>
In-Reply-To: <267936.patch.fc32f5823e12@nixpkgs.nixlore.dev>
References: <267936@nixpkgs.nixlore.dev> <267936.patch.fc32f5823e12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267936#discussion_r1396332658
X-GitHub-Login: markuskowa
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

In the past slurmd had troubles starting if the spooler directory did not exist. Have checked this works reliably?
