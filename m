From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/slurm: use Type="simple" instead of "forking"
Date: Thu, 16 Nov 2023 21:48:47 +0000
Message-ID: <267936.rc1396390360@nixpkgs.nixlore.dev>
In-Reply-To: <267936.rc1396287301@nixpkgs.nixlore.dev>
References: <267936@nixpkgs.nixlore.dev> <267936.rc1396287301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267936#discussion_r1396390360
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

Fails in the nixosTests.slurm for me. Could you check if slurmctld may have failed on you and got restarted by systemd? What crashes the nixosTests is the wait_for_unit, which doesn't care if the service is restarted later
