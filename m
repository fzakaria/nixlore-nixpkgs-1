From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minifox: init at 0.13
Date: Tue, 05 Nov 2024 14:35:37 +0000
Message-ID: <280265.rc1829465594@nixpkgs.nixlore.dev>
In-Reply-To: <280265.patch.8476e4c188a1@nixpkgs.nixlore.dev>
References: <280265@nixpkgs.nixlore.dev> <280265.patch.8476e4c188a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280265#discussion_r1829465594
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/minifox/package.nix b/pkgs/by-name/mi/minifox/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +    runHook preInstall
> +    install -m755 -D minifox $out/bin/minifox
> +    install -m755 -D -d asset $out/bin/asset
> +    for file in $(find asset -type f); do
> +      install -m 644 -D $file $out/bin/$file
> +    done
> +
> +    wrapProgram "$out/bin/minifox" --run 'export MINIFOXWQ_DATA_DIR="$HOME/.openfoxwq"' --run 'mkdir -p "$HOME/.openfoxwq"'

```suggestion
    wrapProgram "$out/bin/minifox" --run 'export MINIFOXWQ_DATA_DIR="$HOME/.openfoxwq"' --run 'mkdir -p "$HOME/.openfoxwq"'
    runHook postInstall
```
