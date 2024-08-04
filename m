From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] material-maker: init at 1.3
Date: Sun, 04 Aug 2024 09:55:52 +0000
Message-ID: <331491.rc1703138916@nixpkgs.nixlore.dev>
In-Reply-To: <331491.patch.2ff37bd463d4@nixpkgs.nixlore.dev>
References: <331491@nixpkgs.nixlore.dev> <331491.patch.2ff37bd463d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331491#discussion_r1703138916
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/material-maker/package.nix b/pkgs/by-name/ma/material-maker/package.nix
> @@ -0,0 +1,157 @@
> [...]
> +        ''
> +    + lib.optionalString stdenvNoCC.isDarwin ''
> +      mkdir -p $out/Applications
> +      find ./ -type d -name "*.app" -exec cp -r {} /destination/directory $out/Applications \;
> +    ''
> +    + ''
> +      runHook postInstall
> +    '';

In my opinion, looping over `getAllOutputNames` is more readable.

Also, since the command that installs the icon also creates the `$out/share` directory, we can move `cp -R $src/doc $out/share` below that so we don't have to `mkdir -p $out/share/`

```suggestion
  installPhase =
    ''
      runHook preInstall
    ''
    + lib.optionalString stdenvNoCC.isLinux ''
      install -D -m 755 $src/material_maker.x86_64 $out/opt/material-maker
      install -D -m 644 $src/material_maker.pck $out/opt/material-maker.pck

      for dir in library nodes environments meshes export; do
        cp -R $src/$dir $out/opt
      done

      install -D -m 644 $src/doc/_static/icon.png -t $out/share/icons/hicolor/256x256/apps/

      mkdir -p $out/bin
      ln -s $out/opt/material-maker $out/bin/material-maker

      cp -R $src/doc $out/share
      cp -R $src/examples $examples

      for output in $(getAllOutputNames); do
        if [ "$output" == "doc" ]; then
          ln -s $doc/share/doc $out/opt/doc
        elif [ "$output" == "examples" ]; then
          ln -s $examples $out/opt/examples
        fi
      done
    ''
    + lib.optionalString stdenvNoCC.isDarwin ''
      mkdir -p $out/Applications
      find ./ -type d -name "*.app" -exec cp -r {} /destination/directory $out/Applications \;
    ''
    + ''
      runHook postInstall
    '';
```
