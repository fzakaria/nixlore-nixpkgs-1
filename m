From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Doc/importNpmLock: general improvements
Date: Sat, 07 Sep 2024 05:56:52 +0000
Message-ID: <340019.rc1747965677@nixpkgs.nixlore.dev>
In-Reply-To: <340019.patch.19c2107c4576@nixpkgs.nixlore.dev>
References: <340019@nixpkgs.nixlore.dev> <340019.patch.19c2107c4576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340019#discussion_r1747965677
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
> @@ -258,34 +258,79 @@ It returns a derivation with all `package-lock.json` dependencies downloaded int
> [...]
>  
> -`importNpmLock` is a Nix function that requires the following optional arguments:
> +This function replaces the npm dependency references in `package.json` and `package-lock.json` with paths to the Nix store.
> +How each dependency is fetched can be customized with the `fetcherOpts` argument.
>  
> -- `npmRoot`: Path to package directory containing the source tree
> +This is simpler and more convenient alternative to [`fetchNpmDeps`](#javascript-buildNpmPackage-fetchNpmDeps) for managing npm dependencies in Nix.
> +There is no need to specify a `hash`; since it relies entirely on the integrity hashes already present in the `package-lock.json` file.

```suggestion
There is no need to specify a `hash`, since it relies entirely on the integrity hashes already present in the `package-lock.json` file.
```
