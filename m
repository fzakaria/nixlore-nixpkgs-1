From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catalyst-browser: init at 3.9.4
Date: Tue, 05 Nov 2024 20:34:23 +0000
Message-ID: <350552.rc1829968096@nixpkgs.nixlore.dev>
In-Reply-To: <350552.r2416636660@nixpkgs.nixlore.dev>
References: <350552@nixpkgs.nixlore.dev> <350552.r2416636660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350552#discussion_r1829968096
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/catalyst/package.nix b/pkgs/by-name/ca/catalyst/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +    rm -rf resources/README.md
> +    rm -rf resources/CODE_OF_CONDUCT.md
> +    rm -rf *.nix
> +    substituteInPlace resources/src/index.html \
> +      --replace-fail 'catalyst-default-distrib' 'catalyst-default-nixpkgs'
> +
> +    substituteInPlace $out/share/applications/${pname}.desktop \
> +      --replace-fail 'Exec=AppRun' 'Exec=${pname}'

```suggestion
      --replace-fail 'Exec=AppRun' 'Exec=${meta.mainProgram}'
```
