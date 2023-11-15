From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] marcel: init at 0.22.2
Date: Wed, 15 Nov 2023 22:44:44 +0000
Message-ID: <267461.rc1394942180@nixpkgs.nixlore.dev>
In-Reply-To: <267461@nixpkgs.nixlore.dev>
References: <267461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267461#discussion_r1394942180
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/marcel/default.nix b/pkgs/shells/marcel/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    cat > $out/bin/marcel <<EOF
> +    #!${bash}/bin/bash
> +    exec python3 -m marcel.main "\$@"
> +    EOF
> +    chmod +x $out/bin/marcel
> +    wrapProgram $out/bin/marcel \
> +    --prefix PYTHONPATH : $out/${python3.sitePackages}
> +  '';

```suggestion
  postFixup = ''
    substituteInPlace $out/bin/marcel \
        --replace python3 ${python3}/bin/python3
    wrapProgram $out/bin/marcel \
        --prefix PYTHONPATH : "$program_PYTHONPATH"
  '';
```
There's no need to manually recreate the `marcel` script, it is automatically done.

The script was also using the fact that `python3` was already installed, so I used `substituteInPlace`

Just having `marcel`'s own `$PYTHONPATH` is not enough, because it has dependencies.
`$program_PYTHONPATH` is a hacky way around the fact that this is not actually a python script.
`$program_PYTHONPATH` is set after `python` wraps all python scripts. This is why I put this into `postFixup` because that runs after that.
