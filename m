From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pie-cli: init at 2.0.1
Date: Wed, 05 Jun 2024 18:12:14 +0000
Message-ID: <317484.rc1628211233@nixpkgs.nixlore.dev>
In-Reply-To: <317484.patch.afd7a4fc7d6b@nixpkgs.nixlore.dev>
References: <317484@nixpkgs.nixlore.dev> <317484.patch.afd7a4fc7d6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317484#discussion_r1628211233
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pie-cli/package.nix b/pkgs/by-name/pi/pie-cli/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +    owner = "Falconerd";
> +    repo = "pie";
> +    rev = "refs/tags/${finalAttrs.version}";
> +    hash = "sha256-qJaQyet6pjvPhBg6p0wxSIJtZE+P7A7XVqzAnvGn12E=";
> +  };
> +
> +  buildPhase = "cc -o pie pie_cli/pie.c -lm";
> +  installPhase = "install -Dm 755 pie $out/bin/pie";

```suggestion
  buildPhase = ''
    runHook preBuild
    ${stdenv.cc.targetPrefix}cc -o pie pie_cli/pie.c -lm
    runHook postBuild
  '';
  
  installPhase = ''
    runHook preInstall
    install -Dm 755 pie $out/bin/pie
    runHook postInstall
  '';
```
