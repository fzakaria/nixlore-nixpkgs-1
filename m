From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] versionCheckHook: init
Date: Fri, 28 Jun 2024 12:59:15 +0000
Message-ID: <320266.rc1658706175@nixpkgs.nixlore.dev>
In-Reply-To: <320266.patch.f42d4debf076@nixpkgs.nixlore.dev>
References: <320266@nixpkgs.nixlore.dev> <320266.patch.f42d4debf076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320266#discussion_r1658706175
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/passthru.chapter.md b/doc/stdenv/passthru.chapter.md
> @@ -75,40 +75,17 @@ The Nixpkgs systems for continuous integration [Hydra](https://hydra.nixos.org/)
> [...]
> -This phase is also suitable for performing a `--version` test for packages that support such flag.
> -Most programs distributed by Nixpkgs support such a `--version` flag, and successfully calling the program with that flag indicates that the package at least got compiled properly.
> +Besides tests provided by upstream, that you run in the [`checkPhase`](#ssec-check-phase), you may want to define tests derivations in the `passthru.tests` attribute, which won't change the build. `passthru.tests` have several advantages over running tests during any of the [standard phases](#sec-stdenv-phases):
> 
> -:::{.example #ex-checking-build-installCheckPhase}
> +- They access the package as consumers would, independently from the environment in which it was built
> +- They Can be run and debugged without rebuilding the package, which is useful if that takes a long time
> +- They Don't add overhead to each build, as opposed checks added to the [`distPhase`](#ssec-distribution-phase), such as [`versionCheckHook`](#versioncheckhook).

```suggestion
- They don't add overhead to each build, as opposed checks added to the [`distPhase`](#ssec-distribution-phase), such as [`versionCheckHook`](#versioncheckhook).
```
