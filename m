From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchgit: add git signature verification
Date: Wed, 04 Dec 2024 22:22:35 +0000
Message-ID: <330457.rc1870360099@nixpkgs.nixlore.dev>
In-Reply-To: <330457.rc1764673512@nixpkgs.nixlore.dev>
References: <330457@nixpkgs.nixlore.dev> <330457.rc1764673512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330457#discussion_r1870360099
X-GitHub-Login: nicoonoclaste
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

Sorry for the late reply, life was somewhat difficult this year.  :sweat: 

> From my understanding, enabling leaveDotGit should not inflate the source size badly, but I didn't test this.

It can in repositories with deep histories, like nixpkgs itself.  (Sorry, I tried to produce an example but GitHub is having issues tonight, so `fetchGit` was taking ~forever.)

> Sadly not, as the fetcher is a fixed-output derivation. If the verification would be part of it instead of a seperate component, it would not run if files with the same checksum already exists in the Nix store.

In your BSc. thesis (and in particular the section you mentioned) the goal is to validate signatures when fetching nixpkgs itself, using `builtins.fetchGit` and *without a known output hash.*  `pkgs.fetchgit` is different, and requires a known output hash; in fact, if one isn't specified, `lib.fakeHash` is used so there will be a mismatch and the user can fill in the actual hash, effectively creating a “trust on first use” model.

If the output hash is known *a priori*, an attacker cannot manipulate[^h] the fetcher's output.  However, git signature validation would still have value in nixpkgs to protect that initial fetch (by a maintainer) and authenticate the versions of upstream packages which are being pinned (by hash) in nixpkgs.

In that case, wouldn't a single-pass implementation address the same threat model?

[^h]: I am implicitely assuming the hash function to be 2nd-[preimage] resistant, but it is also a requirement for cryptographic signatures to work.

[preimage]: https://en.wikipedia.org/wiki/Preimage_attack

> [...] When substituting it, users will only downloaded the files (unless they themselves enabled leaveDotGit).

I think there are two distinct cases to consider:
1. users downloading a prebuilt (and preverified) source tree from a substituter;
2. users of `fetchGit` who are actually fetching from a repository (as well as performing signature verification).

In both single- and two-pass implementations, (1) only receive the necessary data.

My concern is that the time- and storage-overhead of the two pass implementation, would cause users of `fetchGit`, whether nixpkgs contributors or nix users defining custom derivations, to simply not use signature validation (because it makes their builds slower or their system run out of disk space)
