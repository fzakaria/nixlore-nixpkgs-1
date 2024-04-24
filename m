From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] feishin: fix darwin builds
Date: Wed, 24 Apr 2024 06:25:59 +0000
Message-ID: <305344.rc1577333880@nixpkgs.nixlore.dev>
In-Reply-To: <305344.patch.5124a8dbc45e@nixpkgs.nixlore.dev>
References: <305344@nixpkgs.nixlore.dev> <305344.patch.5124a8dbc45e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305344#discussion_r1577333880
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/feishin/default.nix b/pkgs/applications/audio/feishin/default.nix
> @@ -68,36 +77,58 @@ buildNpmPackage {
> [...]
> +    ${
> +      if stdenv.isDarwin then
> +        ''
> +          mkdir -p $out/{Applications,bin}
> +          cp -r release/build/**/Feishin.app $out/Applications/
> +          makeWrapper $out/Applications/Feishin.app/Contents/MacOS/Feishin $out/bin/feishin
> +        ''
> +      else

```suggestion
  '' + lib.optionalString stdenv.isDarwin ''
    mkdir -p $out/{Applications,bin}
    cp -r release/build/**/Feishin.app $out/Applications/
    makeWrapper $out/Applications/Feishin.app/Contents/MacOS/Feishin $out/bin/feishin
  '' + lib.optionalString (!stdenv.isDarwin) ''
```

Please convert the `${if cond then a else b}` interpolations to string concatenations here, and also in `postPatch`, `postBuild`.
