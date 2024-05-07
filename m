From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] build-support/php: reorganize files
Date: Tue, 07 May 2024 09:12:06 +0000
Message-ID: <309605.rc1592091734@nixpkgs.nixlore.dev>
In-Reply-To: <309605.rc1592084533@nixpkgs.nixlore.dev>
References: <309605@nixpkgs.nixlore.dev> <309605.rc1592084533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309605#discussion_r1592091734
X-GitHub-Login: drupol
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

That's the part where I'm confused and where I lack of XP.

> And possibly replacing the with self; with let inherit (self) /* … */; in a preceding commit.

What am I inheriting here? What are the attributes?
