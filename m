From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/slurm: use Type="simple" instead of "forking"
Date: Thu, 16 Nov 2023 23:46:40 +0000
Message-ID: <267936.rc1396506707@nixpkgs.nixlore.dev>
In-Reply-To: <267936.patch.fc32f5823e12@nixpkgs.nixlore.dev>
References: <267936@nixpkgs.nixlore.dev> <267936.patch.fc32f5823e12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267936#discussion_r1396506707
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/computing/slurm/slurm.nix b/nixos/modules/services/computing/slurm/slurm.nix
> @@ -369,13 +381,21 @@ in
> [...]
> +        ExecStart = "${wrappedSlurm}/bin/slurmd -D";
> +        KillMode = "process";
>          LimitMEMLOCK = "infinity";
> -        Delegate="Yes";
> +        LimitNOFILE = 131072;
> +        LimitSTACK = "infinity";
> +        RuntimeDirectoryMode = "0755";
> +        RuntimeDirectory = "slurm";

Actually I got ahead of myself. Upstream doesn't use `RuntimeDirectory` in 23.02.06 yet: https://github.com/SchedMD/slurm/blob/slurm-23-02-6-1/etc/slurmd.service.in

It does in the next release: https://github.com/SchedMD/slurm/blob/6ed43eeee266016ebae370668937ce04901367da/etc/slurmd.service.in#L11-L12

Same goes for slurmdbd by the way
