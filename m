From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/slurm: use Type="simple" instead of "forking"
Date: Thu, 16 Nov 2023 20:55:05 +0000
Message-ID: <267936.rc1396324852@nixpkgs.nixlore.dev>
In-Reply-To: <267936.rc1396287301@nixpkgs.nixlore.dev>
References: <267936@nixpkgs.nixlore.dev> <267936.rc1396287301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267936#discussion_r1396324852
X-GitHub-Login: markuskowa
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

I actually have both running on the same machine and this has never been a problem so far.
