From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos: Add meta.tests
Date: Sat, 21 Jun 2025 12:05:18 +0000
Message-ID: <413892.c2993546585@nixpkgs.nixlore.dev>
In-Reply-To: <413892@nixpkgs.nixlore.dev>
References: <413892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413892#issuecomment-2993546585
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I couldn't find a way to get back a list of the _files_ for the tests belonging to a module.

I don't think the files are what you want, especially if you can have the actual tests, which have `meta.maintainers` on them.
I guess the reason to use files would be use of CODEOWNERS?

Also relevant:
- https://github.com/NixOS/nixpkgs/pull/403839

> Could this eventually replace `all-tests.nix` and create `nixosTests` _from_ `meta.tests`? One step further, this would potentially allow a more "by-name" structure for modules, where I put the `postgresql.nix` module and all its tests into one directory...

Yes, although for nightly CI / build farm duty I think the explicit list may still be more efficient.
Also, if we were to have optional modules that need to be imported by users, we wouldn't have a complete canonical list anymore. For instance, this infrastructure doesn't find tests in profiles.

Other than that, I agree with those thoughts.
Regrouping files by domain is a generally a good thing, with the small caveat that it can be more chaotic in some cases, but I don't think that applies here.

> TLDR: I'm not sure whether the current interface of `{ nixosTests }: ...` is good.

It's an attrset argument, so that it can evolve as needed.
My intent is for it to be called through reflection, similar to what `callPackage` does, but something that suits the transition we wish.

So yes, changes are possible. My goal here is to establish something that works, and I believe it already works quite well this way.
