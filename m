From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dokieli: 0-unstable-2024-09-23 -> 0-unstable-2024-12-12
Date: Fri, 04 Apr 2025 10:02:37 +0000
Message-ID: <395804.rc2028505777@nixpkgs.nixlore.dev>
In-Reply-To: <395804.patch.08c74d53e482@nixpkgs.nixlore.dev>
References: <395804@nixpkgs.nixlore.dev> <395804.patch.08c74d53e482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395804#discussion_r2028505777
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dokieli/package.nix b/pkgs/by-name/do/dokieli/package.nix
> @@ -10,27 +10,28 @@
> [...]
>    installPhase = ''
>      mkdir -p $out/bin
>      cp -r * $out
>    '';
>  
> +  packageJSON = "${src}/package.json";
> +
>    nativeBuildInputs = [ makeWrapper ];

Migrating from `mkYarnPackage` to `stdenv.mkDerivation`

```suggestion
  nativeBuildInputs = [
    makeWrapper
    yarnConfigHook
    yarnBuildHook
    yarnInstallHook
    # Needed for executing package.json scripts
    nodejs
  ];
```

Don't forget to add the inputs at the top, it should be something like:

```nix
{
  lib,
  stdenv,
  fetchFromGitHub,
  yarnConfigHook,
  yarnBuildHook,
  yarnInstallHook,
  # ...
```

Notice that I replaced `mkYarnPackage` with `stdenv`
