From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miru: darwin support, add maintainer
Date: Sun, 23 Jun 2024 12:24:33 +0000
Message-ID: <321539.rc1650063783@nixpkgs.nixlore.dev>
In-Reply-To: <321539.patch.45cfa86fd333@nixpkgs.nixlore.dev>
References: <321539@nixpkgs.nixlore.dev> <321539.patch.45cfa86fd333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321539#discussion_r1650063783
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/miru/darwin.nix b/pkgs/by-name/mi/miru/darwin.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  nativeBuildInputs = [ unzip ];
> +
> +  installPhase = ''
> +    mkdir -p $out/{bin,Applications}
> +    cp -r Miru.app $out/Applications/
> +    ln -s $out/Applications/Miru.app/Contents/MacOS/Miru $out/bin/miru
> +  '';

```suggestion
  nativeBuildInputs = [
    unzip
    makeWrapper
  ];

  installPhase = ''
    runHook preInstall

    mkdir -p $out/{bin,Applications}
    cp -r Miru.app $out/Applications/
    makeWrapper $out/Applications/Miru.app/Contents/MacOS/Miru $out/bin/miru

    runHook postInstall
  '';
```

`$out/bin/miru` won't work as expected when created with `ln -s`.
