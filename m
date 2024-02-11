From: "raspher" <raspher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] skimpdf: init at 1.7.2
Date: Sun, 11 Feb 2024 17:13:13 +0000
Message-ID: <277052.rc1485631179@nixpkgs.nixlore.dev>
In-Reply-To: <277052.patch.4b094f515375@nixpkgs.nixlore.dev>
References: <277052@nixpkgs.nixlore.dev> <277052.patch.4b094f515375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277052#discussion_r1485631179
X-GitHub-Login: raspher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sk/skimpdf/package.nix b/pkgs/by-name/sk/skimpdf/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  nativeBuildInputs = [ undmg ];
> +
> +  sourceRoot = ".";
> +
> +  installPhase = ''
> +    mkdir -p $out/Applications
> +    cp -R *.app $out/Applications

```suggestion
    runHook preInstall
    mkdir -p $out/Applications
    cp -R *.app $out/Applications
    runHook postInstall
```
https://nixos.org/manual/nixpkgs/stable/#sec-stdenv-phases
