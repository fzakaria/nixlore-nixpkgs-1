From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/slurm: use Type="simple" instead of "forking"
Date: Thu, 16 Nov 2023 18:34:31 +0000
Message-ID: <267936.rc1396172801@nixpkgs.nixlore.dev>
In-Reply-To: <267936.patch.fc32f5823e12@nixpkgs.nixlore.dev>
References: <267936@nixpkgs.nixlore.dev> <267936.patch.fc32f5823e12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267936#discussion_r1396172801
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/computing/slurm/slurm.nix b/nixos/modules/services/computing/slurm/slurm.nix
> @@ -369,41 +375,40 @@ in
> [...]
>        serviceConfig = {
> -        Type = "forking";
> -        ExecStart = "${wrappedSlurm}/bin/slurmctld";
> -        PIDFile = "/run/slurmctld.pid";
> +        Type = "simple";
> +        ExecStart = "${wrappedSlurm}/bin/slurmctld -D";
>          ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
> +        LimitNOFILE = 65536;

Cf. e.g. https://github.com/SchedMD/slurm/blob/slurm-23-02-6-1/etc/slurmctld.service.in
