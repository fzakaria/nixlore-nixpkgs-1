From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/README.md: discourage overrideAttrs within Nixpkgs
Date: Tue, 01 Jul 2025 20:29:55 +0000
Message-ID: <421201.c3025406608@nixpkgs.nixlore.dev>
In-Reply-To: <421201@nixpkgs.nixlore.dev>
References: <421201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421201#issuecomment-3025406608
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is not how maintainers feel in practice.

I agree with this - it does not feel like you can do an update of a widely-used package without bearing some responsibility for altered versions of it throughout the tree. This leads to an unfortunate responsibility-without-authority situation where there is at least partial maintenance responsibility for overrides in downstream packages despite the fact that maintainers of dependencies don't really have a strong right to be super opinionated about what a downstream package does. `override` of feature flags is less problematic on this count because they are intended as public API (OTOH, overrides of dependencies are often essentially `overrideAttrs`).

`overrideAttrs` fundamentally breaks an abstraction boundary. It's a useful hack for out-of-Nixpkgs consumers, but makes essentially any change to a package's internals a breaking change.

Triaging `stagjng` regressions with Hydra is also difficult as the nature of the process and our existing tooling makes it hard to know which downstream packages are failing as a result of changes to a dependency you maintain in particular.

I do agree with @risicle that having alternate versions of a package instead of a local `overrideAttrs` will make people more likely to reach for those versions rather than doing better things (bumping their downstream package for compatibility, finding a reliable patch from upstream or otherwise, etc.), and that this is bad. However, my experience is they it is really hard to stop people adding and depending on old versions of things no matter what you do (and as soon as you have two versions you are likely to find you have five in a few years' time).

Having specific versioned packages at least makes it clear when this happening and what needs fixing, and it also gives the maintainers more of a chance to be notified of it and reject it if necessary. We already have an explicit guideline to avoid having multiple versions of packages when possible, which a separate version more clearly violates than a quick `overrideAttrs` hack.

There are cases where an old version of a package is strongly desired to not be readily accessible by maintainers of that package or its containing package set, but is unavoidable in a downstream context. For instance, `ceph` contains an old unmaintained version of the Python `cryptography` library but takes pains to not expose it so that it does not get used inside the Python package set.

These cases are just bad in general and we should do what we can to avoid them, but vendoring the old version as `ceph` does is in some ways superior to `overrideAttrs`: it is clear that the maintainers of the upstream package are not responsible for its quality or keeping it working, which can be clearly expressed in the `meta.maintainers` field, but by completely decoupling changes in the old and new version it also avoids the likelihood of even *implied* responsibility from doing things that would break it were it an `overrideAttrs`. It can also reduce total maintenance burden: maybe the one package that really needs the old version doesn't need half of the features added by dependencies, or maybe we have a patch to make it work on Darwin but the vendoring package is inherently Linux-only. Then the vendored package can be trimmed down to reduce the total maintenance surface area and attendant risk.

(It doesn't fix the case where changes in dependencies of that vendored package themselves break it, which indeed happened with `ceph` and caused it to vendor at least one additional Python library since. It also doesn't avoid security issues in `cryptography` requiring intervention on the vendored package by the security team or others. That's why these situations are still terrible and should be avoided whenever remotely possible. But that's why we already have the guideline against multiple package versions, and `overrideAttrs` would not really make it any better.)
