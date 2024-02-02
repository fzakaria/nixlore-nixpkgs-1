From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ondsel: init at 2024.1.0
Date: Fri, 02 Feb 2024 10:20:06 +0000
Message-ID: <284996.rc1475853900@nixpkgs.nixlore.dev>
In-Reply-To: <284996.patch.23d9bb208d8e@nixpkgs.nixlore.dev>
References: <284996@nixpkgs.nixlore.dev> <284996.patch.23d9bb208d8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284996#discussion_r1475853900
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/ondsel/package.nix b/pkgs/by-name/on/ondsel/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    let contents = appimageTools.extractType2 { inherit pname version src; };
> +    in ''
> +      mv $out/bin/${pname}-${version} $out/bin/${pname}
> +
> +      install -m 444 -D ${contents}/com.ondsel.ES.desktop $out/share/applications/${pname}.desktop
> +
> +      substituteInPlace $out/share/applications/${pname}.desktop \
> +        --replace 'Exec=AppRun' 'Exec=${pname}'

I think the fact that the executable and program name happens to be named the same as the package name is not something we should depend on. If anything, it depends on `meta.mainProgram`, but a string literal is fine too.

```suggestion
      mv $out/bin/ondsel-${version} $out/bin/ondsel
      install -m 444 -D ${contents}/com.ondsel.ES.desktop $out/share/applications/ondsel.desktop
      substituteInPlace $out/share/applications/ondsel.desktop \
        --replace 'Exec=AppRun' 'Exec=ondsel'
```
