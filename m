From: "FlafyDev" <FlafyDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] dart: Use Nix instead of Pub
Date: Sat, 30 Dec 2023 20:16:11 +0000
Message-ID: <263345.rc1438704273@nixpkgs.nixlore.dev>
In-Reply-To: <263345.rc1377378758@nixpkgs.nixlore.dev>
References: <263345@nixpkgs.nixlore.dev> <263345.rc1377378758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263345#discussion_r1438704273
X-GitHub-Login: FlafyDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dart/pub2nix/pubspec-lock.nix b/pkgs/build-support/dart/pub2nix/pubspec-lock.nix
> @@ -0,0 +1,117 @@
> [...]
> +  dependencies = lib.foldlAttrs
> +    (dependencies: name: details: dependencies // { ${dependencyTypes.${details.dependency}} = dependencies.${dependencyTypes.${details.dependency}} ++ [ name ]; })
> +    (lib.genAttrs (builtins.attrValues dependencyTypes) (dependencyType: [ ]))
> +    pubspecLock.packages;
> +
> +  mkHostedDependencySource = name: details:
> +    let
> +      archive = fetchurl {

Ah I see. Is this correct then?
```
  # The hash in `pubspec.lock` is for the archive itself.
  # If we use `fetchTarball` instead of `fetchurl`, we'll need to input the hash for the files after extraction, which we don't have.
  # Additionally, `fetchTarball` fails with "tarball contains an unexpected number of top-level files".
  # https://discourse.nixos.org/t/fetchtarball-with-multiple-top-level-directories-fails/20556
```
