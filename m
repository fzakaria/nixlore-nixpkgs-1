From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stdenv: add uutils-coreutils stdenv #2
Date: Fri, 16 May 2025 16:07:24 +0000
Message-ID: <407301.rc2093323278@nixpkgs.nixlore.dev>
In-Reply-To: <407301.patch.d17c69f30478@nixpkgs.nixlore.dev>
References: <407301@nixpkgs.nixlore.dev> <407301.patch.d17c69f30478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407301#discussion_r2093323278
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -91,6 +91,36 @@ with pkgs;
> [...]
>    clangStdenvNoLibs = mkStdenvNoLibs clangStdenv;
>  
> +  stdenvUutilsCoreutils =
> +    let
> +      uutils-coreutils = pkgs.uutils-coreutils-minimal;
> +      bintools = wrapBintoolsWith {
> +        bintools = stdenv.cc.bintools.bintools;
> +        coreutils = uutils-coreutils;

```suggestion
        coreutils = buildPackages.uutils-coreutils;
```
