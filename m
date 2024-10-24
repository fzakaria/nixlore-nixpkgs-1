From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Package openfoam-org and add openfoam NixOS module
Date: Thu, 24 Oct 2024 19:08:21 +0000
Message-ID: <329527.rc1815575940@nixpkgs.nixlore.dev>
In-Reply-To: <329527.rc1815290487@nixpkgs.nixlore.dev>
References: <329527@nixpkgs.nixlore.dev> <329527.rc1815290487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329527#discussion_r1815575940
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openfoam-org/package.nix b/pkgs/by-name/op/openfoam-org/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +    bash
> +    m4
> +    flex
> +    bison
> +  ];
> +  buildInputs = [
> +    fftw
> +    mpi

`mpi` in `builtInputs` is automatically taken with `getDev` already so you don't need to specify `.dev`, and it's better not to specify so that we don't enforce that the output should necessarily be split out
