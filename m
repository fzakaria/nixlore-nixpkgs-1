From: "trueNAHO" <trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] antora-lunr-extension: init at 1.0.0-alpha.8
Date: Fri, 27 Sep 2024 14:43:12 +0000
Message-ID: <332341.c2379445476@nixpkgs.nixlore.dev>
In-Reply-To: <332341@nixpkgs.nixlore.dev>
References: <332341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332341#issuecomment-2379445476
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The "Vet nixpkgs" action fails with the following error message:

> - pkgs/by-name/an/antora-lunr-extension: File package.nix at line 26 contains the path expression "../antora/test" which may point outside the directory of that package.
>   This is undesirable because it creates dependencies between internal paths, making it harder to reorganise Nixpkgs in the future.
>   Alternatives include:
> [...]
>   - If the path being referenced is internal and has multiple uses, consider passing the file as an explicit `callPackage` argument in `pkgs/top-level/all-packages.nix`.
> [...]
> 
> [...]
> If you're having trouble, ping @NixOS/nixpkgs-vet
>
> -- https://github.com/NixOS/nixpkgs/actions/runs/11072379203/job/30766461579?pr=332341

@philiptaron, how to pass files as an explicit argument when packages are not explicitly defined in `pkgs/top-level/all-packages.nix`, but in `pkgs/by-name/*/*`?

The `../antora/test` path, introduced in commit [42a162d8fd736fae6e9d17d8c65cdf5c3dcc7f94](https://github.com/NixOS/nixpkgs/pull/332341/commits/42a162d8fd736fae6e9d17d8c65cdf5c3dcc7f94) ("antora-lunr-extension: init at 1.0.0-alpha.8"), accesses the Antora test framework introduced in commit [b32d7824bad3130e8f44d74fd1886ac92dbe0577](https://github.com/NixOS/nixpkgs/pull/332341/commits/b32d7824bad3130e8f44d74fd1886ac92dbe0577) ("antora: verify core functionality with a minimal working example").

For reference, commit [b807da48ae86f49ece76ec9d77cb288dc8f50e47](https://github.com/NixOS/nixpkgs/pull/332341/commits/b807da48ae86f49ece76ec9d77cb288dc8f50e47) ("antora: move package into pkgs/by-name directory") explicitly removes the package declaration from `pkgs/top-level/all-packages.nix`.
