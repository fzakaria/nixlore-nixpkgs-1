From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] pnpm.fetchDeps: init
Date: Tue, 07 May 2024 05:48:43 +0000
Message-ID: <290715.c2097498152@nixpkgs.nixlore.dev>
In-Reply-To: <290715@nixpkgs.nixlore.dev>
References: <290715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290715#issuecomment-2097498152
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Of the ecosystems I've dug around in, I can't immediately think of any that fetched dependencies using this technique as well.

Golang:

https://github.com/NixOS/nixpkgs/blob/6de580d56cb7fa273fa689a415a42fd48c897875/pkgs/build-support/go/module.nix#L125

> I was thinking of an architecture that would work and I was hoping to try when I had time: python has a fetchPypi function that we could emulate, so I think building of a fetchNpmRegsitry function could be a good idea.

The problem is not the matching hashes to URLs, but rather the fact that they are available only in `${src}/pnpm-lock.yaml`, meaning you have to evaluate and build `${src}` and only then you'd be able to read `pnpm-lock.yaml` - something that wouldn't be allowed on Hydra and ofborg, that disallow IFD.

This is a somewhat common problem in such ecosystems, and some package maintainers prefer vendoring the lock file into Nixpkgs, (e.g `Cargo.lock`, `package-lock.json`), which allows evaluating the hashes directly and not rely upon any ecosystem. Personally, I find that a big headache as a package maintainer, and I always prefer to avoid it, if possible. see also discussion [here](https://github.com/NixOS/nixpkgs/issues/296856#issuecomment-2003340070).

Having a `fetchPnpmRegistry` function would help if we are aiming towards vendoring `pnpm-lock.json` files for every package that needs it. Hence I personally prefer not putting efforts in that direction, because it is a maintenance headache to update these lock files for packages.

> What if there's an security vulnerability in pnpm, for example, and it has to be removed? All the packages are now broken until it's fixed.

I agree with that a bit. And we can write a program ourselves that will fetch all the sources for us, but that seems rather hard in the case of pnpm, because the format of the `pnpmDeps` derivations is very special. See for example the file layout of `pot.pnpm-deps` (from current `master` branch of Nixpkgs).

Even if you wouldn't mind vendoring `pnpm-lock.json` files into Nixpkgs, and you'd write Nix code that will evaluate these files and iterate all the dependencies and apply a `fetchPnpmRegistry` function to each, you'd have to eventually study the layout that pnpm uses and imitate it.
