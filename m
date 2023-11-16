From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/slurm: use Type="simple" instead of "forking"
Date: Thu, 16 Nov 2023 20:43:10 +0000
Message-ID: <267936.rc1396309610@nixpkgs.nixlore.dev>
In-Reply-To: <267936.patch.fc32f5823e12@nixpkgs.nixlore.dev>
References: <267936@nixpkgs.nixlore.dev> <267936.patch.fc32f5823e12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267936#discussion_r1396309610
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/computing/slurm/slurm.nix b/nixos/modules/services/computing/slurm/slurm.nix
> @@ -429,11 +455,19 @@ in
>          exec ${cfg.package}/bin/slurmdbd -D
>        '';
>  
> +      postStart = ''
> +        for i in $(seq 128) ; do
> +          ${pkgs.netcat-gnu}/bin/nc -z localhost 6819 && exit 0
> +        done
> +        exit 1

Is there a less retarded way to do this?
