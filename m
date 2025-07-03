From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] modules.nixosTest.setPackage: init
Date: Thu, 03 Jul 2025 09:37:14 +0000
Message-ID: <299542.c3031585361@nixpkgs.nixlore.dev>
In-Reply-To: <299542@nixpkgs.nixlore.dev>
References: <299542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299542#issuecomment-3031585361
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Right. At least `setPackage` tries its best for all that, but regardless of this PR, we'll have to accept that either
>
> * `pkg.tests.nixos` is a bit of a lie and doesn't support `(pkg.override* foo).tests.nixos` at all on non-Linux platforms,
>
> * or all packages need to only add NixOS tests in an `// optionalAttrs hostPlatform.isLinux`
>
>
> The latter is more correct, manages expectations better, doesn't lead to subtle impossibilities, and keeps our "infra code" simpler, but it does burden the package authors and the `nixosTests.<...>` and `pkg.tests` users a bit.

OK, I'm starting to understand the problem space a bit more...

`pkg.tests.nixos` on darwin is not testing the darwin package. Thus, it shouldn't be there. Otherwise `nixpkgs-review` output is confusing. Not only is the `(pkg.override* foot).tests.nixos` a lie, but also the regular `pkg.tests.nixos` - it suggests that the darwin-build had been tested, but that's not true.

The whole point of enabling `nixosTests` on darwin is to allow nixpkgs developers on darwin to actually develop for NixOS - and run the tests for that. Correct?

Thus, `nixosTests` should work on darwin, but `pkg.tests.nixos` should not. That would be the best UX/DX.

> all packages need to only add NixOS tests in an `// optionalAttrs hostPlatform.isLinux`

Can we maybe make this part of what's currently called `setPackage`?

Aka, turns this function into a "do everything that needs to be done to run this test via pkg.passthru.tests sensibly". Set the right package, return an empty attrset for darwin, .. maybe something else (in the future).
