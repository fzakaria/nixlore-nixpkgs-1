From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-desktop: add darwin support and do minor refactor
Date: Sat, 08 Mar 2025 00:01:26 +0000
Message-ID: <369559.rc1985859559@nixpkgs.nixlore.dev>
In-Reply-To: <369559.patch.de0b5d91b29e@nixpkgs.nixlore.dev>
References: <369559@nixpkgs.nixlore.dev> <369559.patch.de0b5d91b29e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369559#discussion_r1985859559
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwarden-desktop/package.nix b/pkgs/by-name/bi/bitwarden-desktop/package.nix
> @@ -150,33 +167,37 @@ buildNpmPackage rec {
> [...]
> +    ${lib.optionalString stdenv.hostPlatform.isDarwin ''
> +      mkdir -p $out/Applications
> +      cp -r apps/desktop/dist/mac*/Bitwarden.app $out/Applications
> +      makeWrapper $out/Applications/Bitwarden.app/Contents/MacOS/Bitwarden $out/bin/bitwarden
> +    ''}
> +
> +    ${lib.optionalString stdenv.hostPlatform.isLinux ''
> +      mkdir -p $out/opt/Bitwarden

```suggestion
  '' + lib.optionalString stdenv.hostPlatform.isDarwin ''
      mkdir -p $out/Applications
      cp -r apps/desktop/dist/mac*/Bitwarden.app $out/Applications
      makeWrapper $out/Applications/Bitwarden.app/Contents/MacOS/Bitwarden $out/bin/bitwarden
  '' + lib.optionalString stdenv.hostPlatform.isLinux ''
      mkdir -p $out/opt/Bitwarden
```
Please use this style of conditional multiline strings
