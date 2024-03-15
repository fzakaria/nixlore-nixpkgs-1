From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] proton-ge-bin: init at 9-1, nixos/steam: use steamcompattool output for extraCompatPackages
Date: Fri, 15 Mar 2024 20:03:11 +0000
Message-ID: <296009.rc1526780204@nixpkgs.nixlore.dev>
In-Reply-To: <296009.patch.74c55dbb2546@nixpkgs.nixlore.dev>
References: <296009@nixpkgs.nixlore.dev> <296009.patch.74c55dbb2546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296009#discussion_r1526780204
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proton-ge-bin/package.nix b/pkgs/by-name/pr/proton-ge-bin/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +  buildCommand = ''
> +    runHook preBuild
> +
> +    # Provide an error message when adding it to an env
> +    echo "${finalAttrs.pname} should not be installed into environments. Please use programs.steam.extraCompatPackages." > $out
> +
> +    ln -s $src $steamcompattool

just for me to understand what we are doing here.
Basically we are using fetchzip, that automatically extracts to $src, on  building the derivation we link $src to $steamcompattool.

A small question about the log, shouldnt that also be printed when building the derivation (overall) derivation in hydra later? I mean likely no one might care about that (just to understand it).


and as second question (related to https://github.com/NixOS/nixpkgs/pull/295785#discussion_r1524227440):
> We could symlink that to $out/share/steam/compatibilitytools.d/$name/ too now that I think about it.


I assume that you dropped that idea, correct? (fine for me, just that i did not overlook something)
