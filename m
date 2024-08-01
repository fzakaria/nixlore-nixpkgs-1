From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] material-maker: init at 1.3
Date: Thu, 01 Aug 2024 14:29:34 +0000
Message-ID: <331491.rc1700305266@nixpkgs.nixlore.dev>
In-Reply-To: <331491.patch.2ff37bd463d4@nixpkgs.nixlore.dev>
References: <331491@nixpkgs.nixlore.dev> <331491.patch.2ff37bd463d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331491#discussion_r1700305266
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/material-maker/package.nix b/pkgs/by-name/ma/material-maker/package.nix
> @@ -0,0 +1,144 @@
> [...]
> +    cp -r ./src/material_maker_1_3_linux/nodes $out/libexec
> +    chmod -R 755 $out/libexec/nodes
> +
> +    install -d -m 755 $out/bin
> +    ln -s $out/libexec/material-maker $out/bin/material-maker
> +
> +    runHook postInstall
> +  '';

We can simplify copying the required directories using a for loop. I don't think it's really necessary to modify their permissions, though. Feel free to also set those if you think otherwise, though.

Also, the icon exists in the source under `$src/doc/_static/icon.png` which we can just copy that over.

```suggestion
  installPhase = ''
    runHook preInstall

    install -D -m 755 $src/material_maker.x86_64 $out/libexec/material-maker
    install -D -m 644 $src/material_maker.pck $out/libexec/material-maker.pck

    for dir in examples library nodes doc environments meshes export; do
      cp -R $src/$dir $out/libexec
    done

    install -D -m 644 $src/doc/_static/icon.png -t $out/share/icons/hicolor/256x256/apps/

    mkdir -p $out/bin
    ln -s $out/libexec/material-maker $out/bin/material-maker

    runHook postInstall
  '';
```
