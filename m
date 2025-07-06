From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moonring: init at 0.0.950
Date: Sun, 06 Jul 2025 15:03:56 +0000
Message-ID: <422840.rc2188379289@nixpkgs.nixlore.dev>
In-Reply-To: <422840.rc2188055781@nixpkgs.nixlore.dev>
References: <422840@nixpkgs.nixlore.dev> <422840.rc2188055781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422840#discussion_r2188379289
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/moonring/package.nix b/pkgs/by-name/mo/moonring/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +
> +  # The `cat` bit is a hack suggested by whitelje (https://github.com/ethangreen-dev/lovely-injector/pull/66#issuecomment-2319615509)
> +  # to make it so that love will pick up Moonring as the game name.
> +  installPhase = ''
> +    runHook preInstall
> +    install -Dm444 $tmpdir3/moonring-6.png -t $out/share/icons
> +
> +    cat ${lib.getExe love} $patchedExe > $out/share/Moonring

The "build process" for Love2D games is done by appending a zip file to an executable file. Both of these files are binary files.

Most of this code came from the Balatro port where they do the same thing: https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ba/balatro/package.nix
