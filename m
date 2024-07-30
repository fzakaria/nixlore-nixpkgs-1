From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: drop outdated aliases
Date: Tue, 30 Jul 2024 17:13:33 +0000
Message-ID: <331017.rc1697313459@nixpkgs.nixlore.dev>
In-Reply-To: <331017.rc1697298335@nixpkgs.nixlore.dev>
References: <331017@nixpkgs.nixlore.dev> <331017.rc1697298335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331017#discussion_r1697313459
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/default.nix b/pkgs/development/python-modules/torch/default.nix
> @@ -202,8 +202,12 @@ let
>        ]);
>      "MPI cudatoolkit does not match cudaPackages.cudatoolkit" =
>        MPISupport && cudaSupport && (mpi.cudatoolkit != cudaPackages.cudatoolkit);
> +    # This used to be a deep package set comparison between cudaPackages and
> +    # effectiveMagma.cudaPackages, but it made it evaluation too strict. This

I pushed a fix to avoid the extra roundtrip:)
