From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gromacs: set mainProgram
Date: Mon, 26 Aug 2024 09:03:12 +0000
Message-ID: <336968.rc1730938187@nixpkgs.nixlore.dev>
In-Reply-To: <336968.patch.383f196584bf@nixpkgs.nixlore.dev>
References: <336968@nixpkgs.nixlore.dev> <336968.patch.383f196584bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336968#discussion_r1730938187
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/molecular-dynamics/gromacs/default.nix b/pkgs/applications/science/molecular-dynamics/gromacs/default.nix
> @@ -146,5 +146,6 @@ in stdenv.mkDerivation rec {
>      '';
>      platforms = platforms.unix;
>      maintainers = with maintainers; [ sheepforce markuskowa ];
> +    mainProgram = "gmx";

```suggestion
    mainProgram = if enableMpi then "gmx_mpi" else "gmx";
```

Good idea, the MPI main executable is `gmx_mpi` though :) But yes, we should set this attribute for Gromacs.
