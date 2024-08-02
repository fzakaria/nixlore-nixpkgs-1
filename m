From: "d-brasher" <d-brasher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] material-maker: init at 1.3
Date: Fri, 02 Aug 2024 21:22:56 +0000
Message-ID: <331491.rc1702330657@nixpkgs.nixlore.dev>
In-Reply-To: <331491.patch.2ff37bd463d4@nixpkgs.nixlore.dev>
References: <331491@nixpkgs.nixlore.dev> <331491.patch.2ff37bd463d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331491#discussion_r1702330657
X-GitHub-Login: d-brasher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/material-maker/package.nix b/pkgs/by-name/ma/material-maker/package.nix
> @@ -0,0 +1,133 @@
> [...]
> +    ''
> +    + lib.optionalString stdenv.isDarwin ''
> +      mkdir -p $out/Applications
> +      cp -r ./material_maker.app $out/Applications
> +    ''
> +    + ''
> +      runHook postInstall
> +    '';

```suggestion
    ''
      runHook preInstall
    ''
    + lib.optionalString stdenv.isLinux ''
      install -D -m 755 $src/material_maker.x86_64 $out/opt/material-maker
      install -D -m 644 $src/material_maker.pck $out/opt/material-maker.pck

      mkdir -p $out/share/
      cp -R $src/doc $out/share
    ''
    # Symlink docs if the corresponding output is installed
    # This allows opening documentation directly from the app
    + lib.optionalString (builtins.elem "doc" finalAttrs.meta.outputsToInstall or []) ''
      ln -s $doc/share/doc $out/opt/doc
    ''
    + ''
      for dir in library nodes environments meshes export; do
        cp -R $src/$dir $out/opt
      done

      cp -R $src/examples $examples

      install -D -m 644 $src/doc/_static/icon.png -t $out/share/icons/hicolor/256x256/apps/

      mkdir -p $out/bin
      ln -s $out/opt/material-maker $out/bin/material-maker
    ''
    + lib.optionalString stdenv.isDarwin ''
      mkdir -p $out/Applications
      cp -r ./material_maker.app $out/Applications
    ''
    + ''
      runHook postInstall
    '';

  outputs = [ "out" "doc" "examples" ];
```

This is a proposal to use `/opt` and to modularize the package into three outputs (the main one, the documentation and the examples), in order to save disk space for a minimal install.

See https://nixos.org/manual/nixpkgs/stable/#chap-multiple-output.

I'm not sure at all that the commented passage is the correct way to have a cross-output symlink, I'd let someone more expert than me comment on this approach.
