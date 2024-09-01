From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] balatro: init at 1.0.1n, lovely-injector: init at 0.6.0
Date: Sun, 01 Sep 2024 22:35:44 +0000
Message-ID: <338610.rc1740205784@nixpkgs.nixlore.dev>
In-Reply-To: <338610.patch.24c766e018f1@nixpkgs.nixlore.dev>
References: <338610@nixpkgs.nixlore.dev> <338610.patch.24c766e018f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338610#discussion_r1740205784
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/balatro/package.nix b/pkgs/by-name/ba/balatro/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +    mkdir -p $out/bin
> +    cat > $out/bin/balatro <<EOF
> +    #!${pkgs.stdenv.shell}
> +    ${
> +      if withMods then "LD_PRELOAD=${pkgs.lovely-injector}/lib/liblovely.so" else ""
> +    } exec $out/share/Balatro
> +    EOF
> +    chmod +x $out/bin/balatro

```suggestion
    install -Dm444 $tmpdir/resources/textures/2x/balatro.png -t $out/share/icons/

    cat ${lib.getExe love} $patchedExe > $out/share/Balatro
    
    makeWrapper $out/share/Balatro $out/bin/balatro \
      ${lib.optionalString withMods "--prefix LD_PRELOAD : '${lovely-injector}/lib/liblovely.so'"}
```

The `cat` and `LD_PRELOAD` give me pause, but this is how we'd write it most clearly. I'd have to test this out to see if there's an even simpler way to write this.
