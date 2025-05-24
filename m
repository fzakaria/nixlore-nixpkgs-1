From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "lib.meta.availableOn: Return false if pkg parameter is null"
Date: Sat, 24 May 2025 08:52:21 +0000
Message-ID: <410179.c2906644477@nixpkgs.nixlore.dev>
In-Reply-To: <410179@nixpkgs.nixlore.dev>
References: <410179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410179#issuecomment-2906644477
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Edit: I do want to emphasize up‐front that I *am* sorry about this and I think clearly there were procedural failings here that led to this. I’m disappointed too that everything went the way it did, even though I do think this was the right call in the circumstances that I found myself in yesterday. I also regret not checking my mail more diligently the past few days, because if I had seen the `sdl3` bug report and workaround sooner this could have been slightly less rushed. More on that further down, but discussion of the actual change first.

> Making `lib.meta.availableOn stdenv.hostPlatform null` evaluate to `true` isn't just weird & surprising, but makes it so that what almost every caller _actually_ wants to do is: `fooSupport ? libfoo != null && lib.meta.availableOn stdenv.hostPlatform libfoo`
> 
> while the intuitive caller code: `fooSupport ? lib.meta.availableOn stdenv.hostPlatform libfoo` results in `fooSupport` being `true` when `libfoo` is null (i.e. not available), & only false when indicated through some meta platform attribute.

The point is that `libfoo` being `null` does *not* reliably mean it’s not available. When packages are defined as `null` it as (or more) often means that the package is *not needed* but its functionality is available. It’s not just Darwin; `libintl` has been `null` on glibc‐based platforms and `gettext` on other platforms since 2018, which means your change would break availability checks for `libintl` on Musl, Darwin, and FreeBSD. `libuuid` is another example that has been this way since 2009(!).

It’s okay to think that using `null` for that is bad and should be changed, but I simply don’t think it’s true that a package being set to `null` usually means that it should be considered unavailable outside of overrides, and I think it’s a bad interface to pick `null` there – because a package can write `buildInputs = [ package-that-might-be-unavailable ];` expecting it to always work and silently get nothing rather than an error. `null`’s behaviour as a build input makes much more sense in the case where the fundamental request can be satisfied but no explicit input is required.

If a package exposes a `fooSupport` parameter, the correct way to use the override interface is of course to pass `fooSupport` explicitly. If a package has locally‐defined, non‐exported support check that conditions solely on availability checks – which FWIW I don’t think is the right way to define a public interface that deliberately lets you omit features anyway – you can work around it by passing an explicitly unavailable package, but I think that if a package wants to offer a toggle for a dependency like that it should export the flag as a parameter. If it’s really committed to the behaviour of `null` as the interface for overriding a dependency that needs explicit flag‐passing logic, then yes, it could add `pkg != null && …`, but I don’t think that’s the common case (and clearly in the case of `sdl3` it would produce obviously wrong results).

I think that `null` as an override only works well when the logic is as simple as including a dependency or not. And it doesn’t work at all if you want to allow disabling OpenGL on Darwin, or `gettext` support on glibc platforms – any build system doing auto‐detection will still find those because they’re always present, and that’s why `null` is used for those cases.

As for weird and surprising – tastes differ, I guess. I found the `null` behaviour very surprising and I still think it’s wrong even in theory.

But as @K900 said, this isn’t really about the change itself; it’s about the decisions that seemed necessary to make given the timing and circumstances of its merge and discovery.

> This whole rushed process is incredibly dissappointing & highly demotivational. I expect better.

I’m sorry about that, but we’re talking about an incompatible change to `lib` that was merged after freeze without substantive review, and AFAICT only discovered by anyone else on release day because of a real‐world in‐tree breakage. Not reverting would have been committing to supporting the behaviour for the entirety of 25.05 and, if the consensus is against it, figuring out how to safely revert back the behaviour of a function that has AFAIK always behaved this way. If the release was not hours away, I would have preferred to wait much longer for feedback. FWIW, I did try to poll opinions in the development room on Matrix to get as much data about how people feel about the semantics and it did not seem like anyone thought `null` inputs should behave this way.

I think the correct thing is probably something like `inherentPackage` and `unavailablePackage` stubs. `inherentPackage` can make sure you don’t try to look at its `outPath` too hard and `unavailablePackage` can prevent accidental use of interfaces that are just plain unsupported on a given system. Then we can decide whether we want to save `null` solely for the case of quickly overriding to drop a dependency that doesn’t need any feature flag logic, or whether we want to very gradually deprecate `null` as a build input entirely and tell people to pass an empty stub package for such cases.

So – I know it’s absolutely not your fault that the change you proposed before the freeze was merged after it, and I do feel bad about how this went. But this happened hours before release and it looked like we were about to ship as stable a non‐release‐noted breaking change to a fundamental function that seemingly nobody other than the person merging it had really seen, that broke a pre‐existing in‐tree user, that was merged after the freeze, and that everyone present seemed to agree incorrect. That seemed to me a risk too big to take, even if, in the fullness of time, consensus decided that your change was the right direction to go in after all. I really am sorry and understand that it’s demotivating, but I guess all I can ask is how you think I should have handled the situation better?
