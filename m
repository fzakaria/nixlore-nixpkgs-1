From: "trueNAHO" <trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-rebuild: cleanup
Date: Thu, 26 Dec 2024 23:36:36 +0000
Message-ID: <368364.rc1898147344@nixpkgs.nixlore.dev>
In-Reply-To: <368364.patch.b9712c952992@nixpkgs.nixlore.dev>
References: <368364@nixpkgs.nixlore.dev> <368364.patch.b9712c952992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368364#discussion_r1898147344
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild/package.nix b/pkgs/by-name/ni/nixos-rebuild/package.nix

> ```
> Run if result/bin/nixpkgs-vet --base "$base" .; then
> - pkgs/by-name/ni/nixos-rebuild: File package.nix at line 18 contains the path expression "./../../../../nixos/modules/installer/tools/nix-fallback-paths.nix" which may point outside the directory of that package.
>   This is undesirable because it creates dependencies between internal paths, making it harder to reorganise Nixpkgs in the future.
>   Alternatives include:
>   - If you are creating a new version of a package with a common file between versions, consider following the recommendation in https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name#recommendation-for-new-packages-with-multiple-versions.
>   - If the path being referenced could be considered a stable interface with multiple uses, consider exposing it via a `pkgs` attribute, then taking it as a attribute argument in package.nix.
>   - If the path being referenced is internal and has multiple uses, consider passing the file as an explicit `callPackage` argument in `pkgs/top-level/all-packages.nix`.
>   - If the path being referenced is internal and will need to be modified independently of the original, consider copying it into the pkgs/by-name/ni/nixos-rebuild directory.
>
> This PR introduces the problems listed above. Please fix them before merging, otherwise the base branch would break.
> To run locally: ./ci/nixpkgs-vet.sh master https://github.com/NixOS/nixpkgs.git
> If you're having trouble, ping @NixOS/nixpkgs-vet
> Error: Process completed with exit code 1.
> ```
>
> -- https://github.com/NixOS/nixpkgs/actions/runs/12505685594/job/34889420432?pr=368364

Consider replacing

https://github.com/NixOS/nixpkgs/blob/907847da93f22844d882c08362f657a7f27906c4/pkgs/by-name/ni/nixos-rebuild/package.nix#L18

with:

```nix
  fallback = import "${nixpkgs}/nixos/modules/installer/tools/nix-fallback-paths.nix";
```
