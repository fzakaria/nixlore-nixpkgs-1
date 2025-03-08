From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-desktop: add darwin support and do minor refactor
Date: Sat, 08 Mar 2025 00:10:13 +0000
Message-ID: <369559.rc1985864014@nixpkgs.nixlore.dev>
In-Reply-To: <369559.rc1985859559@nixpkgs.nixlore.dev>
References: <369559@nixpkgs.nixlore.dev> <369559.rc1985859559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369559#discussion_r1985864014
X-GitHub-Login: TomaSajt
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

Have we decided that one way is better than the other way?
