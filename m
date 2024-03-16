From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] proton-ge-bin: init at 9-1, nixos/steam: use steamcompattool output for extraCompatPackages
Date: Sat, 16 Mar 2024 11:08:03 +0000
Message-ID: <296009.rc1527153926@nixpkgs.nixlore.dev>
In-Reply-To: <296009.rc1526780204@nixpkgs.nixlore.dev>
References: <296009@nixpkgs.nixlore.dev> <296009.rc1526780204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296009#discussion_r1527153926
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


> Which log are you talking about?

I assume that this should be shown in the build logs, isn't it? I mean buildCommand is run when building the derivation eG on hydra or?
