From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] furmark: init at 2.3.0.0
Date: Mon, 20 May 2024 10:10:15 +0000
Message-ID: <290458.rc1606550234@nixpkgs.nixlore.dev>
In-Reply-To: <290458.rc1606539245@nixpkgs.nixlore.dev>
References: <290458@nixpkgs.nixlore.dev> <290458.rc1606539245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290458#discussion_r1606550234
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fu/furmark/package.nix b/pkgs/by-name/fu/furmark/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +  '';
> +
> +  postFixup = ''
> +    for i in $(find $out/share/furmark -maxdepth 1 -type f -executable); do
> +      makeWrapper "$i" "$out/bin/$(basename "$i")" \
> +        --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ vulkan-loader ]}
> +    done
> +  '';

Actually just tested, even dropping `preFixup` and using
```sh
    mkdir -p $out/bin
    for i in $(find $out/share/furmark -maxdepth 1 -type f -executable); do
      ln -s "$i" "$out/bin/$(basename "$i")"
    done
```
in the `installPhase` seems to work fine.
