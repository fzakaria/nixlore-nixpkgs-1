From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] treewide: passthru outputBin as `bin`
Date: Fri, 27 Jun 2025 15:51:24 +0000
Message-ID: <418439.c3013520909@nixpkgs.nixlore.dev>
In-Reply-To: <418439@nixpkgs.nixlore.dev>
References: <418439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418439#issuecomment-3013520909
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> It would force derivation authors have to address the silent footgun.

I don't think there's a good solution for them at that point.



To make that useful, `meta.mainProgram` would have to be set for `dev` only. That's not supported, and I doubt that we should, for the sake of simplicity.
Fundamentally, `dev` is not a package, but an _output_ of a package. It seems that we are conflating those concepts. `builtins.derivation` and `mkDerivation` conflate those concepts too, but in a different way that's not compatible with the new requirement you're imposing (`getExe` works for `.dev`).

It seems that we have two branches we could follow.
- **proper package** Do we want `.dev` to be a proper package (package attrset) that satisfies the expectations that we have for normal packages, or
- **detail of package** do we treat `.dev` as an optional part of the normal package attrset

> `dev` is one step up in the cross stack

Assuming the implied idea that steps are similar to steps, this hints at **proper package**.
We should probably make the platforms explicit besides through `stdenv`.
Then we can state the rules that
for any package `pkg: pkg.dev.hostPlatform == pkg.buildPlatform`
for any package `pkg: pkg.dev.targetPlatform == pkg.hostPlatform`
for any package `pkg: pkg.hostPlatform.canExecute (lib.getExe pkg)`
for any package `pkg` with `.dev`, `pkg.dev` is a package

and from the above we can infer that `lib.getExe pkg.dev` executes on `pkg.dev.hostPlatform` aka `pkg.buildPlatform`.

That's a situation I'd be comfortable with.
The alternative, **detail of package** doesn't seem quite as nice to me, as we'd be duplicating logic to work specially for the `dev` output, or with separate functions and attributes like `lib.getDevExe` and `meta.mainDevProgram`.
It does not require as much change, but it seems to lead to a local optimum. It doesn't feel to me like the final solution.
