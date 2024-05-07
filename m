From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] build-support/php: reorganize files
Date: Tue, 07 May 2024 09:06:37 +0000
Message-ID: <309605.rc1592084533@nixpkgs.nixlore.dev>
In-Reply-To: <309605.patch.3d155494e45d@nixpkgs.nixlore.dev>
References: <309605@nixpkgs.nixlore.dev> <309605.patch.3d155494e45d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309605#discussion_r1592084533
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
> @@ -46,15 +46,19 @@
> [...]
> +    inherit (self) callPackage;
> +  };
> +in {
> +  inherit buildPecl;
>  
> -  mkComposerRepository = callPackage ../build-support/php/build-composer-repository.nix { };
> -  buildComposerProject = callPackage ../build-support/php/build-composer-project.nix { };
> +  inherit (builders.v1) buildComposerProject composerHooks mkComposerRepository;

Why not just:

```suggestion
lib.makeScope pkgs.newScope (self: with self; let
  builders = import ../build-support/php/builders {
    inherit callPackages callPackage buildPecl;
  };
in {
  buildPecl = callPackage ../build-support/php/build-pecl.nix {
    php = php.unwrapped;
  };

  inherit (builders.v1) buildComposerProject composerHooks mkComposerRepository;
```

And possibly replacing the `with self;` with `let inherit (self) /* … */;` in a preceding commit.
