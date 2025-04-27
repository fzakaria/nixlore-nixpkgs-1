From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add Nixpkgs entrypoint lib, `<flake>.lib.nixpkgs.configure`, `(import <nixpkgs>).configure`
Date: Sun, 27 Apr 2025 15:19:04 +0000
Message-ID: <402298.c2833508751@nixpkgs.nixlore.dev>
In-Reply-To: <402298@nixpkgs.nixlore.dev>
References: <402298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402298#issuecomment-2833508751
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been thinking a bit about the nixpkgs entrypoint / how to call "nixpkgs the function" in the last couple of days. I'm coming from #380342 and how the top-level package sets like `pkgsCross`, `pkgsStatic` & co. are just really bad in some ways. In https://github.com/NixOS/nixpkgs/pull/400351#issuecomment-2827478701, I argued that there are two aspects to those package sets:
- hiding knowledge of different flags / combinations behind a single keyword
- a much better CLI interface, because it's based on attr paths

Those aspects are orthogonal to this PR here, which is precisely about the other case - calling `nixpkgs` from code with a flexible interface. But I came to some of the same conclusions and was thinking about how to implement an entirely new entrypoint, that doesn't need to stay backwards-compatible. With a new interface, which would do the "composition" (e.g. cross + static etc.) before even calling nixpkgs, we could avoid #380342 and friends entirely.

I think it makes sense to think about both things at the same time and implement something that works well for both. For example, if we find a better way to say "I want a fully static package sets" instead of `pkgsStatic`, then this is something that people might want to use via code as well, so that they don't need to replicate the knowledge that is in the definition of `pkgsStatic` themselves. Possibly even more so for `pkgsCross` / the `system/examples.nix` file.

The `__functor` (TIL) approach nicely merges the traditional and the new interfaces and avoids calling nixpkgs twice. The way, that I came up with, to achieve the same via CLI is to add a new top-level folder. In my local experiments, I called this folder `overrides`, because it would contain overrides for the nixpkgs-function arguments. I think this folder could equally well be called `configure`, though - which I quite like.

The idea would then be to turn:
- `nix-build -A pkgsStatic.hello` into `nix-build configure -A static.pkgs.hello` or
- `nix build '.#pkgsStatic.hello'` into `nix build './configure#static.pkgs.hello`.

I'm not too happy with the latter, and also experimented with a fake derivation in the flake's `packages` output, which would allow it more like `nix build '.#configure.static.pkgs.hello'`, but that would essentially take away the name `configure` from the package set for the old interface.

Those attribute chains could then be arbitrarily nested, so we could for example do `cross.x86_64-freebsd.static.pkgs.hello`. `.pkgs` ends the configuration part and actually calls the nixpkgs function. By making the `configure` function proposed in this PR an attrset with `__functor` itself, we could also expose those attributes in the same for usage via code. Thus, we could do something like `<flake>.lib.nixpkgs.configure.cross.x86_64-freebsd.static.pkgs` etc. (Note: I am surely not bound to the term "cross"...)

I'd really like to hear your thoughts on this.
