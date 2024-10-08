From: "trueNAHO" <trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] antora-lunr-extension: init at 1.0.0-alpha.8
Date: Tue, 08 Oct 2024 13:43:59 +0000
Message-ID: <332341.c2399890836@nixpkgs.nixlore.dev>
In-Reply-To: <332341@nixpkgs.nixlore.dev>
References: <332341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332341#issuecomment-2399890836
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [Vet nixpkgs action](https://github.com/NixOS/nixpkgs/actions/runs/11236691789/job/31237377565?pr=332341) fails with the following error message:

> ```
> - pkgs/by-name/an/antora: File test/default.nix at line 32 contains the path expression "../../../../build-support/fetchgit/deterministic-git" which may point outside the directory of that package.
>   This is undesirable because it creates dependencies between internal paths, making it harder to reorganise Nixpkgs in the future.
>   Alternatives include:
>   - If you are creating a new version of a package with a common file between versions, consider following the recommendation in https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name#recommendation-for-new-packages-with-multiple-versions.
>   - If the path being referenced could be considered a stable interface with multiple uses, consider exposing it via a `pkgs` attribute, then taking it as a attribute argument in package.nix.
>   - If the path being referenced is internal and has multiple uses, consider passing the file as an explicit `callPackage` argument in `pkgs/top-level/all-packages.nix`.
>   - If the path being referenced is internal and will need to be modified independently of the original, consider copying it into the pkgs/by-name/an/antora directory.
> ```

@philiptaron, how should we resolve this?
