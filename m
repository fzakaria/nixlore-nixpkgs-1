From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam-play-none: init at 0-unstable-2022-12-15
Date: Fri, 24 May 2024 06:37:54 +0000
Message-ID: <314116.rc1612919584@nixpkgs.nixlore.dev>
In-Reply-To: <314116.patch.0f463229ec19@nixpkgs.nixlore.dev>
References: <314116@nixpkgs.nixlore.dev> <314116.patch.0f463229ec19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314116#discussion_r1612919584
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/steam-play-none/package.nix b/pkgs/by-name/st/steam-play-none/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    # Make it impossible to add to an environment. You should use the appropriate NixOS option.
> +    # Also leave some breadcrumbs in the file.
> +    echo "${finalAttrs.name} should not be installed into environments. Please use programs.steam.extraCompatPackages instead." > $out
> +
> +    ln -s $src $steamcompattool
> +
> +    runHook postBuild
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall

    # Make it impossible to add to an environment. You should use the appropriate NixOS option.
    # Also leave some breadcrumbs in the file.
    echo "${finalAttrs.name} should not be installed into environments. Please use programs.steam.extraCompatPackages instead." > $out

    install -Dt $steamcompattool compatibilitytool.vdf toolmanifest.vdf
    install -Dt $steamcompattool -m755 launch.sh

    runHook postInstall

  '';
```
