From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/slurm: use Type="simple" instead of "forking"
Date: Thu, 16 Nov 2023 20:39:21 +0000
Message-ID: <267936.rc1396306084@nixpkgs.nixlore.dev>
In-Reply-To: <267936.rc1396287301@nixpkgs.nixlore.dev>
References: <267936@nixpkgs.nixlore.dev> <267936.rc1396287301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267936#discussion_r1396306084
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

Well I added an ugly hack for when slurmctld and slurmdbd are on the same node and test locally. Maybe I should actually do the hack in slurmctld's `preStart` instead, but then we need to move `AccountingStorageHost` from `extraConfig` into a separate option. I also reported the issue upstream: https://bugs.schedmd.com/show_bug.cgi?id=18222
