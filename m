From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/slurm: use Type="simple" instead of "forking"
Date: Thu, 16 Nov 2023 23:01:45 +0000
Message-ID: <267936.rc1396474267@nixpkgs.nixlore.dev>
In-Reply-To: <267936.rc1396287301@nixpkgs.nixlore.dev>
References: <267936@nixpkgs.nixlore.dev> <267936.rc1396287301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267936#discussion_r1396474267
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/slurm.nix b/nixos/tests/slurm.nix
> @@ -126,8 +126,17 @@ in {
>  
>    testScript =
>    ''
> +  # There's currently no way for slurmdbd to signal its readyness to slurmctld.
> +  # If slurmctld happens to start before slurmdbd, it errors out.

`nix build -L github:NixOS/nixpkgs/df97ef0253a41d03c4ad71055d3c0524a5c3d013#nixosTests.slurm`

I get `slurmctld[774]: fatal: You are running with a database but for some reason we have no TRES from it.  This should only happen if the database is down and you don't have 
any state files` somewhere in the middle of the logs, and then later `srun` failing. I definitely did have `wait_for_unit` failing a few times, but maybe I didn't split the commits too well (I just rebased after the fact)

Cf. https://github.com/NixOS/nixpkgs/pull/267936/commits/df97ef0253a41d03c4ad71055d3c0524a5c3d013
