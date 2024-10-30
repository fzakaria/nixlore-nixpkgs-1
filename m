From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Nixpkgs documentation: reword info about version testers
Date: Wed, 30 Oct 2024 05:15:59 +0000
Message-ID: <348025.rc1821889892@nixpkgs.nixlore.dev>
In-Reply-To: <348025.rc1807456582@nixpkgs.nixlore.dev>
References: <348025@nixpkgs.nixlore.dev> <348025.rc1807456582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348025#discussion_r1821889892
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/passthru.chapter.md b/doc/stdenv/passthru.chapter.md
> @@ -75,17 +75,16 @@ The Nixpkgs systems for continuous integration [Hydra](https://hydra.nixos.org/)
> [...]
> +- They don't add overhead to each build, as opposed to checks added by the [`installCheckPhase`](#ssec-installCheck-phase), such as [`versionCheckHook`](#versioncheckhook).
> +- For content-addressed derivations, they test the executable __after__ rewriting instead of _before_, catching cases when the rewriting would break the executable.
> 
> -It is also possible to use `passthru.tests` to test the version with [`testVersion`](#tester-testVersion), but since that is pretty trivial and recommended thing to do, we recommend using [`versionCheckHook`](#versioncheckhook) for that, which has the following advantages over `passthru.tests`:
> -
> -- If the `versionCheckPhase` (the phase defined by [`versionCheckHook`](#versioncheckhook)) fails, it triggers a failure which can't be ignored if you use the package, or if you find out about it in a [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review) report.
> -- Sometimes packages become silently broken - meaning they fail to launch but their build passes because they don't perform any tests in the `checkPhase`. If you use this tool infrequently, such a silent breakage may rot in your system / profile configuration, and you will not notice the failure until you will want to use this package. Testing such basic functionality ensures you have to deal with the failure when you update your system / profile.
> -- When you open a PR, [ofborg](https://github.com/NixOS/ofborg)'s CI _will_ run `passthru.tests` of [packages that are directly changed by your PR (according to your commits' messages)](https://github.com/NixOS/ofborg?tab=readme-ov-file#automatic-building), but if you'd want to use the [`@ofborg build`](https://github.com/NixOS/ofborg?tab=readme-ov-file#build) command for dependent packages, you won't have to specify in addition the `.tests` attribute of the packages you want to build, and no body will be able to avoid these tests.

> > Hmm in principal I don't mind much how this got moved and rephrased into `versionCheckHook.section.md`, but I think there should be a single place in which we compare both of the methods. Perhaps the "Package tests" subtitle in `pkgs/README.md` is a better? What do you think? If you agree we should concentrate the information about this somewhere, I hope we'd agree the correct thing to do would be to link from here and from `versionCheckHook.section.md` to that comparison section.
>
> Comparing both methods on a third place is a nice idea. I will do this asap.

One more thing: I don't like how this section was moved to a different place on a different commit (I'm reviewing this PR commit-wise).
