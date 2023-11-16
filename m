From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/slurm: use Type="simple" instead of "forking"
Date: Thu, 16 Nov 2023 20:19:23 +0000
Message-ID: <267936.rc1396287301@nixpkgs.nixlore.dev>
In-Reply-To: <267936.patch.c26869338690@nixpkgs.nixlore.dev>
References: <267936@nixpkgs.nixlore.dev> <267936.patch.c26869338690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267936#discussion_r1396287301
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

Omg, this is so frustrating, if I put slurmdbd and slurmctld on the same node, it fails again: slurmctld begins to start as part of `multi-user.target`, and even if it has `after = [ "slurmdbd.service" ]`, by the time `slurmdbd` is actually ready, the slurmctld has already tried connecting to it and failed
