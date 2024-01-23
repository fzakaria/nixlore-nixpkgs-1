From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] {mpich,openmpi}: optionally link against slurm's libpmi2
Date: Tue, 23 Jan 2024 16:00:55 +0000
Message-ID: <283071.rc1463517311@nixpkgs.nixlore.dev>
In-Reply-To: <283071.patch.9a26abf0a5e4@nixpkgs.nixlore.dev>
References: <283071@nixpkgs.nixlore.dev> <283071.patch.9a26abf0a5e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283071#discussion_r1463517311
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/computing/slurm/default.nix b/pkgs/servers/computing/slurm/default.nix
> @@ -76,12 +91,52 @@ stdenv.mkDerivation rec {
> [...]
> +  preFixup = ''
> +    moveToOutput 'lib/slurm' "''${!outputBin}"
> +    while read -r -d' ' pattern || [[ -n "$pattern" ]] ; do
> +      echo "moveToOutput \"$pattern\" \"''${!outputBin}\"" >&2
> +      moveToOutput "$pattern" "''${!outputBin}"
> +    done <<< "$outputBinReferences"
> +
> +    moveToOutput '**/*.la' "''${!outputDev}"

You can remove the *.la files. They are not needed to best of my knowledge.
