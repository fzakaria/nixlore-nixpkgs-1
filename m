From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] proton-ge-bin: init at 9-1, nixos/steam: use steamcompattool output for extraCompatPackages
Date: Sat, 16 Mar 2024 12:47:27 +0000
Message-ID: <296009.rc1527168497@nixpkgs.nixlore.dev>
In-Reply-To: <296009.rc1526780204@nixpkgs.nixlore.dev>
References: <296009@nixpkgs.nixlore.dev> <296009.rc1526780204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296009#discussion_r1527168497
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

Ah nvm, the line was to long and it did not fit on my screen... so i did not see the ` > $out ` on the echo.
I thought that it would be a log when building, but with the pipe it make more sense to me and its clear now
Sorry for the noise and thanks for still trying to explain... :laughing:
