From: "scd31" <scd31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chasemapper: init at 1.5.3
Date: Mon, 28 Apr 2025 17:29:17 +0000
Message-ID: <400088.rc2064152875@nixpkgs.nixlore.dev>
In-Reply-To: <400088.rc2063584078@nixpkgs.nixlore.dev>
References: <400088@nixpkgs.nixlore.dev> <400088.rc2063584078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400088#discussion_r2064152875
X-GitHub-Login: scd31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chasemapper/package.nix b/pkgs/by-name/ch/chasemapper/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +    mkdir -p $out/bin
> +    cp -r chasemapper $out/
> +    cp -r static $out/
> +    cp -r templates $out/
> +    install horusmapper.py $out/
> +    echo "#!${bash}/bin/bash" > $out/bin/chasemapper
> +    echo $out/horusmapper.py '"$@"' >> $out/bin/chasemapper
> +    chmod +x $out/bin/chasemapper

Something like this?

```
  installPhase = ''
    runHook preInstall

    mkdir -p $out/bin
    cp -r chasemapper $out/
    cp -r static $out/
    cp -r templates $out/
    install horusmapper.py $out/
    cp (${
      writeShellApplication {
        name = "chasemapper";
        text = "$out/horusmapper.py \"$@\"";
      }
    }) $out/bin/chasemapper

    runHook postInstall
  '';
```

Not really sure how to do this properly. It's not working because `$out` isn't bound in the inner string
