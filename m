From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/passthru: improve sanctioned use of installCheckPhase
Date: Sat, 15 Jun 2024 18:59:06 +0000
Message-ID: <319087.rc1641404228@nixpkgs.nixlore.dev>
In-Reply-To: <319087.patch.cf39d24e8afc@nixpkgs.nixlore.dev>
References: <319087@nixpkgs.nixlore.dev> <319087.patch.cf39d24e8afc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319087#discussion_r1641404228
X-GitHub-Login: abathur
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

```suggestion
- Access the package outputs as any consumer would, with an environment set up with either `stdenv` or `environment.systemPackages`, and without temporary build artifacts and state produced in `configurePhase` and `buildPhase`.
```

Just fixes. Generally like this better, though I'm still personally a little unsure about the "with an environment set up with either `stdenv` or `environment.systemPackages`" bit: 
- Is it clarifying something specific beyond what "as any consumer would" already implies?
- I'm not sure I grok how the `environment.systemPackages` bit fits--is there any testing context in which a passthru test would run with all of the user's systemPackages in scope? (That seems undesirable and a sure source of flakiness, unless maybe it's gesturing at grafting in NixOS VM tests? If the latter, it's worth clarifying.)
- It reads like a complete list, but I imagine it's leaving out cases?
