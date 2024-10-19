From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Nixpkgs documentation: reword info about version testers
Date: Sat, 19 Oct 2024 19:23:46 +0000
Message-ID: <348025.rc1807457074@nixpkgs.nixlore.dev>
In-Reply-To: <348025.patch.c2d89a15ae88@nixpkgs.nixlore.dev>
References: <348025@nixpkgs.nixlore.dev> <348025.patch.c2d89a15ae88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348025#discussion_r1807457074
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/versionCheckHook.section.md b/doc/hooks/versionCheckHook.section.md
> @@ -22,14 +24,54 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +
> +- Since [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review) does not execute `passthru.tests` attributes, it will not execute `passthru.tests.version`.
> +
> +  On the other hand, `versionCheckPhase` will be executed as a regular phase during the build time of the derivation, therefore it will be indirectly catched by `nixpkgs-review`, working around this limitation.
> +
> +- When a pull request is opened against Nixpkgs repository, [ofborg](https://github.com/NixOS/ofborg)'s CI will automatically run `passthru.tests` attributes for the packages that are [directly changed by your PR (according to your commits' messages)](https://github.com/NixOS/ofborg?tab=readme-ov-file#automatic-building).
> +
> +  However, ofBorg does not run the `passthru.tests` attributes for _transitive dependencies_ of those packages. To execute them, commands like [`@ofborg build dependency1 dependency2 ...`](https://github.com/NixOS/ofborg?tab=readme-ov-file#build) are needed.

```suggestion
  However, ofBorg does not run the `passthru.tests` attributes for _transitive dependencies_ of those packages. To execute them, commands like [`@ofborg build dependency1.passthru.tests dependency2.passthru.tests ...`](https://github.com/NixOS/ofborg?tab=readme-ov-file#build) are needed.
```
