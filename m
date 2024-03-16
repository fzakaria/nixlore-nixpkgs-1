From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] proton-ge-bin: init at 9-1, nixos/steam: use steamcompattool output for extraCompatPackages
Date: Sat, 16 Mar 2024 10:35:49 +0000
Message-ID: <296009.rc1527149569@nixpkgs.nixlore.dev>
In-Reply-To: <296009.rc1526780204@nixpkgs.nixlore.dev>
References: <296009@nixpkgs.nixlore.dev> <296009.rc1526780204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296009#discussion_r1527149569
X-GitHub-Login: Atemu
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

> A small question about the log, shouldnt that also be printed when building the derivation (overall) derivation in hydra later? I mean likely no one might care about that (just to understand it).

Which log are you talking about?
