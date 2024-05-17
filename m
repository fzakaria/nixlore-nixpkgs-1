From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] changelog-d: 0.1-git-2816ddb -> 1.0
Date: Fri, 17 May 2024 13:50:12 +0000
Message-ID: <312442.rc1605044339@nixpkgs.nixlore.dev>
In-Reply-To: <312442.patch.31a42541af18@nixpkgs.nixlore.dev>
References: <312442@nixpkgs.nixlore.dev> <312442.patch.31a42541af18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312442#discussion_r1605044339
X-GitHub-Login: fgaz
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

Using a stable version breaks ./updateScript.nix. On the other hand, nix-update should now work. It won't update the list of dependencies, but those shouldn't change much.

Since the haskellPackages part of this packages will no longer be overwritten it might make sense to merge the two files. Should I do that?
