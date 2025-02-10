From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eslint: 9.10.0 -> 9.20.0
Date: Mon, 10 Feb 2025 22:41:34 +0000
Message-ID: <380585.rc1950003765@nixpkgs.nixlore.dev>
In-Reply-To: <380585.patch.2133ff69f58c@nixpkgs.nixlore.dev>
References: <380585@nixpkgs.nixlore.dev> <380585.patch.2133ff69f58c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380585#discussion_r1950003765
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/es/eslint/package.nix b/pkgs/by-name/es/eslint/package.nix
> @@ -30,11 +30,16 @@ buildNpmPackage' rec {
> [...]
>    dontNpmBuild = true;
>    dontNpmPrune = true;
>  
> +  postFixup = ''
> +    # Remove broken symlink
> +    rm $out/lib/node_modules/eslint/node_modules/eslint-config-eslint
> +  '';
> +

```suggestion
  postInstall = ''
    mkdir -p $out/lib/node_modules/eslint/packages
    cp -r $src/packages/eslint-config-eslint $out/lib/node_modules/eslint/packages
  '';
```
this? Don't know if we need to build it as a subproject and include it or can just copy it as-is
