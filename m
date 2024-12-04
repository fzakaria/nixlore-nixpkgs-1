From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: fix passthru tests
Date: Wed, 04 Dec 2024 13:55:20 +0000
Message-ID: <354018.rc1869568179@nixpkgs.nixlore.dev>
In-Reply-To: <354018.patch.0462ffbc3070@nixpkgs.nixlore.dev>
References: <354018@nixpkgs.nixlore.dev> <354018.patch.0462ffbc3070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354018#discussion_r1869568179
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nexusmods-app/package.nix b/pkgs/by-name/ne/nexusmods-app/package.nix
> @@ -140,10 +141,22 @@ buildDotnetModule (finalAttrs: {
> [...]
> +            {
> +              nativeBuildInputs = [ finalAttrs.finalPackage ];
> +              FONTCONFIG_FILE = makeFontsConf {
> +                fontDirectories = [ ];
> +              };
> +            }
> +            ''
> +              export XDG_DATA_HOME="$(pwd)/data"

minor nit, but you should be able to use `$PWD` here instead of `$(pwd)`
