From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Investigate packaging Rust crates separately
Date: Sun, 11 Aug 2024 09:38:03 +0000
Message-ID: <333702.c2282696702@nixpkgs.nixlore.dev>
In-Reply-To: <333702@nixpkgs.nixlore.dev>
References: <333702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333702#issuecomment-2282696702
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't quite get why non-update operations on the package set would cause rebuilds. When you add or remove packages from the set, the existing entries should stay the same.
> 
> Updates would of course need to be done in a staged manner like all of our package sets already do.

If we have one `Cargo.lock` file that we pass down to all Rust derivations, then any change to that lock file at all will rebuild all Rust derivations. Clearly that’s no good, so we need to filter down what parts of the lock file affect derivation hashes. If we had content‐addressed derivations, we could simply have a derivation that looks at the `src`’s `Cargo.toml` and narrows down the `Cargo.lock` as applicable, to use as an input to the actual build.

Unfortunately we don’t have content‐addressed derivations, so we have to do the narrowing at Nix evaluation time without access to the `src`. That means encoding some information redundant to the `Cargo.toml` files in Nix code.

In other words, we need explicit dependency lists of some kind. The trivial solution would be to just list every entry that would be relevant to the `Cargo.lock` file in each derivation, but that would be verbose and have a lot of churn. Since we’re having to specify dependencies anyway, that’s why I’ve warmed to @alyssais’ solution: each Rust derivation specifies its *direct* dependencies with major versions, which are themselves derivations that specify their direct dependencies, etc., and we achieve the desired end result without a global lock file. The result looks a lot like a typical package set, except source‐based (because Cargo) and largely automatically generated.

> We're talking about large text files here, not large binary files (Binary Large OBject). Those get deduped just fine. I've deduped a dozen or two ~30MiB files into a few MiBs using a git repo before where tar.xz, borg, bup and zpaq would all produce something on the order of 200MiB.
> 
> You should generally never store BLOBs in git unless they're really tiny and perhaps not even then. We should probably enforce this in Nixpkgs btw. but that's for another topic.

`blob` is the Git internals term for file content objects. FWIW, @MostAwesomeDude’s statements match my distant recollection of how Git works.

> I am sceptical of this. Using the python package set is extremely annoying because I end up overwriting it to lock dependencies to the version the package needs. So the approach hinted at earlier with one package per minor version would be much appreciated.

The Python ecosystem is *much* worse about following SemVer and avoiding gratuitous breaking changes than Rust. Cargo assumes SemVer, and the convention in Rust is to just pin a minimum version and let Cargo automatically pick higher versions within that major bound. Rust developers are generally sticklers enough about breaking changes that this just works. The idea is that we would package one minor version of every SemVer‐*major* version we need (i.e. 0.1.\*, 0.2.\*, 1.\*, 2.\*, …).

There are still opportunities for [Hyrum’s law](https://www.hyrumslaw.com) issues when we pick versions that aren’t the exact ones pinned in upstream lock files, so we may end up having to package multiple minor versions of the same major version sometimes, but that will hopefully be rare enough that the small amount of manual intervention required won’t be too annoying.

Also, to be clear, I’m solely focused on in‐tree Nixpkgs use right now. It’s not (yet) my expectation that anyone outside of Nixpkgs would consume this package set rather than doing the same things they’d do now.
