From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php: 8.2 -> 8.3
Date: Sat, 09 Nov 2024 16:47:11 +0000
Message-ID: <354568.c2466281114@nixpkgs.nixlore.dev>
In-Reply-To: <354568@nixpkgs.nixlore.dev>
References: <354568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354568#issuecomment-2466281114
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Shouldn't we add a release note ?

Sure, but given that we'll probably target 25.05 I figured it doesn't make sense to write anything now since the file doesn't even exist.

And after sleeping over it, I think it's the right call to not do a last minute bump.

Going to add release notes after branchoff.

> Not checking with and let is fine I think. I skimmed through it and couldn't find stuff that could potentionally break. If there is, it's indeed a good opportunity to pin versions, like you said.

So I think previously it was always someone else was doing the default package bumps, but now that I had to do it, it got me thinking: it's a pretty annoying task to find modules that are using `pkgs.php` and then having to find out if the package is in a version supporting the new interpreter (especially painful if said package fails to have a `composer.json` with said metadata in 2024).

My suggestion would be fairly simple: let's not do that anymore (duh!).
I mean, I'd expect the package maintainer to know the PHP interpreter situation best (from all NixOS maintainers). And if it's clear that the package won't be able to bump quickly[1], I'd expect them to pin PHP to the correct minor release and if not I'd consider that a bug.

If a package keeps up with new PHP versions quickly (and also keeps supporting older interpreters), it may be fine to just use `pkgs.php`, but that's it basically.

WDYT?

[1] We're pretty slow to bump the default right now anyways and should probably establish some rules around that.
