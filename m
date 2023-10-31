From: "FlafyDev" <FlafyDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] dart: Use Nix instead of Pub
Date: Tue, 31 Oct 2023 10:32:43 +0000
Message-ID: <263345.rc1377378758@nixpkgs.nixlore.dev>
In-Reply-To: <263345.patch.65b0c270c2c5@nixpkgs.nixlore.dev>
References: <263345@nixpkgs.nixlore.dev> <263345.patch.65b0c270c2c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263345#discussion_r1377378758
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

why not use fetchTarBall?
