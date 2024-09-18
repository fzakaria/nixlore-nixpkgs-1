From: "flandweber" <flandweber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchgit: add git signature verification
Date: Wed, 18 Sep 2024 10:27:25 +0000
Message-ID: <330457.rc1764809899@nixpkgs.nixlore.dev>
In-Reply-To: <330457.rc1764673512@nixpkgs.nixlore.dev>
References: <330457@nixpkgs.nixlore.dev> <330457.rc1764673512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330457#discussion_r1764809899
X-GitHub-Login: flandweber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgit/default.nix b/pkgs/build-support/fetchgit/default.nix
> @@ -84,7 +87,9 @@ stdenvNoCC.mkDerivation {
>    # > from standard in as a newline-delimited list instead of from the arguments.
>    sparseCheckout = builtins.concatStringsSep "\n" sparseCheckout;
>  
> -  inherit url rev leaveDotGit fetchLFS fetchSubmodules deepClone branchName nonConeMode postFetch;
> +  inherit url rev fetchLFS fetchSubmodules deepClone branchName nonConeMode postFetch;
> +
> +  leaveDotGit = leaveDotGit || verifyCommit || verifyTag;

Do you mean as part of the downloading fetcher?

Sadly not, as the fetcher is a fixed-output derivation.
If the verification would be part of it instead of a seperate component, it would not run if files with the same checksum already exists in the Nix store.
I tried to explain the problem in detail in https://landweber.xyz/ba.pdf Section 5.1.5
Also see https://github.com/NixOS/nixpkgs/pull/43233#issuecomment-589913599

From my understanding, enabling leaveDotGit should not inflate the source size badly, but I didn't test this.
In any case, this is only relevant when building the derivation. When substituting it, users will only downloaded the files (unless they themselves enabled leaveDotGit).
