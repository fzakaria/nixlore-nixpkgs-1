From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: File set library tracking issue and feature requests
Date: Sun, 10 Nov 2024 13:19:11 +0000
Message-ID: <266356.c2466733325@nixpkgs.nixlore.dev>
In-Reply-To: <266356@nixpkgs.nixlore.dev>
References: <266356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266356#issuecomment-2466733325
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With Flakes, the exclusion of `.git` is almost unavoidable. You'd have to use `file://` installables on the command line to avoid the normal git-based behavior, but this is not feasible for flakes that are imported using Flake `inputs`.

Instead, Flakes gives you a `.rev` attribute that contains the commit hash.

This solves a reproducibility problem: if you include for example `.git/refs/heads`, your derivation hash will depend on the set of all refs, which changes all the time as the project develops. When building a past version, branches that were created or deleted since then will cause changes in the hash, causing different inputs hashes, rebuilds and cache misses, unnecessary redeployments, and frustrated collaborators.

If you're in a monorepo, or really any large enough repo where the majority of files isn't consumed by a single derivation, I would recommend against even using `.rev` because it causes unnecessary rebuilds just to update the version everywhere, even when a change only happened in some corner of the repo.
Or at least use it in fewer places. Using it in a wrapper derivation or config file that's added after the build may be ok, if the main concern is build time. It doesn't solve the redeployments, and not 100% of the cache misses, but those may not be an real problem in some cases.
