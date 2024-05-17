From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] changelog-d: 0.1-git-2816ddb -> 1.0
Date: Fri, 17 May 2024 15:36:04 +0000
Message-ID: <312442.rc1605206230@nixpkgs.nixlore.dev>
In-Reply-To: <312442.rc1605044339@nixpkgs.nixlore.dev>
References: <312442@nixpkgs.nixlore.dev> <312442.rc1605044339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312442#discussion_r1605206230
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/changelog-d/package.nix b/pkgs/by-name/ch/changelog-d/package.nix
> @@ -13,17 +13,11 @@ let
> [...]
>      ];
>  
>    mkDerivationOverrides = finalAttrs: oldAttrs: {
>  
> -    version = oldAttrs.version + "-git-${lib.strings.substring 0 7 oldAttrs.src.rev}";
> -
> -    # nix-shell ./maintainers/scripts/update.nix --argstr package changelog-d
> -    passthru.updateScript = lib.getExe (callPackage ./updateScript.nix { });

I think the separation between generated code and overrides is helpful, but I can see other options, including
- you taking over the Nixpkgs maintainership of this package
- publishing releases to hackage
  - makes it easy for the Cabal project to use the release (not everyone uses Nix there, I suppose)
  - also solves https://github.com/NixOS/nixpkgs/pull/302917#issuecomment-2111870428
