From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add PAM support to SLURM
Date: Sun, 23 Feb 2025 12:47:52 +0000
Message-ID: <384285.rc1966770465@nixpkgs.nixlore.dev>
In-Reply-To: <384285.patch.3acd000d3477@nixpkgs.nixlore.dev>
References: <384285@nixpkgs.nixlore.dev> <384285.patch.3acd000d3477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384285#discussion_r1966770465
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/slurm/package.nix b/pkgs/by-name/sl/slurm/package.nix
> @@ -144,16 +145,34 @@ stdenv.mkDerivation rec {
> [...]
> -    rm -f $out/lib/*.la $out/lib/slurm/*.la
> -  '';
> +  postInstall =
> +    (lib.optionalString enablePAM ''
> +      # pam_slurm requires access to installed libslurm
> +      mkdir -p $out/lib/security
> +      cd contribs/pam
> +      make && make install

`make` should belong into the `buildPhase` (i.e. `postBuild`)
