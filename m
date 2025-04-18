From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vengi-tools: fix build on darwin
Date: Fri, 18 Apr 2025 14:57:05 +0000
Message-ID: <399609.rc2050740799@nixpkgs.nixlore.dev>
In-Reply-To: <399609.patch.236a54dd8480@nixpkgs.nixlore.dev>
References: <399609@nixpkgs.nixlore.dev> <399609.patch.236a54dd8480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399609#discussion_r2050740799
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/vengi-tools/default.nix b/pkgs/applications/graphics/vengi-tools/default.nix
> @@ -73,33 +79,35 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -  '';
> +  postInstall =
> +    if stdenv.hostPlatform.isDarwin then
> +      ''
> +        mkdir -p $out/Applications
> +        for app in $out/*.app; do
> +          mv "$app" $out/Applications/
> +        done

```suggestion
        mv $out/*.app $out/Applications/
```
