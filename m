From: "wattmto" <wattmto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-desktop: add darwin support and do minor refactor
Date: Fri, 07 Mar 2025 22:52:39 +0000
Message-ID: <369559.rc1985814906@nixpkgs.nixlore.dev>
In-Reply-To: <369559.patch.de0b5d91b29e@nixpkgs.nixlore.dev>
References: <369559@nixpkgs.nixlore.dev> <369559.patch.de0b5d91b29e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369559#discussion_r1985814906
X-GitHub-Login: wattmto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwarden-desktop/package.nix b/pkgs/by-name/bi/bitwarden-desktop/package.nix
> @@ -75,32 +79,39 @@ buildNpmPackage rec {
> [...]
> +      rustPlatform.cargoCheckHook
> +      rustPlatform.cargoSetupHook
> +    ]
> +    ++ lib.optionals stdenv.hostPlatform.isLinux [
> +      copyDesktopItems
> +    ]
> +    ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +      xcbuild

```suggestion
      xcbuild
      darwin.autoSignDarwinBinariesHook
```

aarch64-darwin requires binaries to be signed.
