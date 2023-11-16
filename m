From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/slurm: use Type="simple" instead of "forking"
Date: Thu, 16 Nov 2023 23:47:55 +0000
Message-ID: <267936.rc1396507453@nixpkgs.nixlore.dev>
In-Reply-To: <267936.rc1396506707@nixpkgs.nixlore.dev>
References: <267936@nixpkgs.nixlore.dev> <267936.rc1396506707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267936#discussion_r1396507453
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

The tests pass 🤔
