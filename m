From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Nixpkgs documentation: reword info about version testers
Date: Thu, 31 Oct 2024 11:57:09 +0000
Message-ID: <348025.rc1824330512@nixpkgs.nixlore.dev>
In-Reply-To: <348025.rc1821912604@nixpkgs.nixlore.dev>
References: <348025@nixpkgs.nixlore.dev> <348025.rc1821912604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348025#discussion_r1824330512
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -741,6 +741,34 @@ stdenv.mkDerivation {
> [...]
> +
> +Nixpkgs provides two tools for this task: [`testers.testVersion`](#tester-testVersion) and [`versionCheckHook`](#versioncheckhook).
> +
> +#### Comparison between `versionCheckHook` and `testers.testVersion`
> +
> +The most notable difference between `versionCheckHook` and `testers.testVersion` is that `versionCheckHook` runs at the build time of the package, while `passthru.tests.versions` executes a whole derivation that depends on the package.
> +
> +The advantages of `testers.testVersion` over `versionCheckHook` are listed at [Package tests](#var-passthru-tests-packages) already. Below we will list some advantages of `versionCheckHook` over `testers.testVersion`:

> [You suggested to put the comparison in pkgs/README](https://github.com/NixOS/nixpkgs/pull/348025#discussion_r1807456582) before.

I know, but I didn't anticipate that it'd come out so inconsistent, because you'd keep the pros and cons of `testVersion` elsewhere. What I suggested was (this time more accurately):

Put the 2x2 matrix of pros & cons of both `testVersion` & `versionCheckHook` in a neutral place like `pkgs/README.md`, and link to that comparison section from both `testVersion`'s documentation and `versionCheckHook.section.md`. Mention shortly the motivation to use either tests in `testVersion`'s documentation and `versionCheckHook.section.md`.

I cannot promise I'd approve such a change never the less, because if we can (and I think we should) reach a consensus that one of the approaches should be the default approach to use, there is no justification for putting such an exhaustive 2x2 matrix of pros and cons in a neutral place.
