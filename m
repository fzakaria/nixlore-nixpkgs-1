From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/passthru: improve sanctioned use of installCheckPhase
Date: Sat, 15 Jun 2024 21:00:02 +0000
Message-ID: <319087.rc1641505310@nixpkgs.nixlore.dev>
In-Reply-To: <319087.rc1641404228@nixpkgs.nixlore.dev>
References: <319087@nixpkgs.nixlore.dev> <319087.rc1641404228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319087#discussion_r1641505310
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/passthru.chapter.md b/doc/stdenv/passthru.chapter.md
> @@ -94,19 +94,21 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +
> +Testing with a clean environment is encouraged to ensure the `bin/` entrypoints are properly wrapped and self-contained, and do not depend on variables like PYTHONPATH and PERL5LIB being configured.
>  :::
>  
>  However, tests that are non-trivial will better fit into `passthru.tests` because they:
>  
> -- Access the package as consumers would, independently from the environment in which it was built
> +- Access the package outputs as any consumer would, with an environment as setup up with either `stdenv` or `environment.systemPackages`, and without temporary build artifacts and state produced in `configurePhase` and `buildPhase`.

The reason I mention those two means of consuming a package is because of the various hooks that run through the packages and ensure their propagated inputs are also added  and set up in various ways. It should read as non-exhausive. `environment.systemPackages` is a means of adding a package to your environment.

how about

```suggestion
- Access the package outputs as any consumer would, for example like the environments set up when using `nix-shell`, `stdenv`, or `environment.systemPackages`, and without the temporary build artifacts and state produced in `configurePhase` and `buildPhase`.
```
