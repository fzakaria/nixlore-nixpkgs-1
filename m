From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] treewide: Use `genericBuild` or `runPhase` to run phases manually whenever appropriate
Date: Sat, 30 Mar 2024 21:52:38 +0000
Message-ID: <299045.rc1545501260@nixpkgs.nixlore.dev>
In-Reply-To: <299045.patch.b191a299f630@nixpkgs.nixlore.dev>
References: <299045@nixpkgs.nixlore.dev> <299045.patch.b191a299f630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299045#discussion_r1545501260
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/make-package-set.nix b/pkgs/development/haskell-modules/make-package-set.nix
> @@ -576,9 +576,8 @@ in package-set { inherit pkgs lib callPackage; } self // {
>            ];
>            dontUnpack = false;
>          } ''
> -        unpackPhase
> -        cd "''${sourceRoot:-.}"
> -        patchPhase
> +        # Unpack and patch
> +        phases="''${prePhases[*]-} unpackPhase patchPhase" genericBuild

To test this you would need to build a Haskell package while applying `haskellPackages.buildFromCabalSdist` to it.
