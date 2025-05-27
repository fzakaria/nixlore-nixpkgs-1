From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tabby-terminal-bin: init at 1.0.223
Date: Tue, 27 May 2025 22:30:11 +0000
Message-ID: <408724.rc2110406591@nixpkgs.nixlore.dev>
In-Reply-To: <408724.patch.4d3fd91ab99e@nixpkgs.nixlore.dev>
References: <408724@nixpkgs.nixlore.dev> <408724.patch.4d3fd91ab99e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408724#discussion_r2110406591
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tabby-terminal-bin/package.nix b/pkgs/by-name/ta/tabby-terminal-bin/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +
> +  extraInstallCommands = ''
> +    # Add desktop convencience stuff
> +    install -Dm444 ${appimageContents}/tabby.desktop -t $out/share/applications
> +    install -Dm444 ${appimageContents}/tabby.png -t $out/share/pixmaps
> +    mv $out/bin/${pname} $out/bin/tabby
> +    substituteInPlace $out/share/applications/tabby.desktop \
> +      --replace 'Exec=AppRun' "Exec=$out/bin/tabby --"

```suggestion
      --replace-fail 'Exec=AppRun' 'Exec=tabby'
```

`--replace-fail` is a more robust alternative to `--replace`.

Absolute paths shouldn't really be used in desktop files, the executables should be found in the PATH instead.
However it is unfortunate that this executable shares its name with other executables, thus possibly making them be confused when resolving from the PATH... (but I guess people shouldn't be installing two executables with the same name into their PATH, so it should be fine, I think)

Also, why was `--` required here?
