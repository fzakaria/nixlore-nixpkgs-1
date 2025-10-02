From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] stdenv: pURL implementation
Date: Thu, 02 Oct 2025 11:30:21 +0000
Message-ID: <421125.c3360714164@nixpkgs.nixlore.dev>
In-Reply-To: <421125@nixpkgs.nixlore.dev>
References: <421125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421125#issuecomment-3360714164
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've posted some thoughts in the matrix and I'll provide them in a collapsed section but I'll try refine things here:

Firstly, thanks for trying to push forward pURL in nixpkgs. I truly believe pURL can be a better solution than CPE and I want it to expand and be used better.

My biggest problem here is `python313Packages.pandas` just doesn't equal `pkg:pypi/pandas`.
The biggest strength of pURL is it more clearly defines what it's referring to than CPE and doesn't need centralized management.
Just saying the pURL of our packages is a different package is a misuse of pURL.

Now I do understand the reason why. If a vuln is raised against `pkg:pypi/pandas` it can be handy to naively map vulns to `python313Packages.pandas` for scanners etc. I can see this fitting into the https://github.com/Nix-Security-WG/nix-security-tracker story.

A truly accurate application of pURL would be to raise the vuln against `pkg:github/pandas-dev/pandas@x.y.z` not the pypi package, then have a mapping between `pypi`, `deb`, `rpm`, `nix`, to the source `pkg:github/...`.
Luckily this is something nix is almost perfect for. But because other ecosystems aren't quite as easy to compute backwards the actual source it's clear why many current usages just point to repos like `pypi`.

---

If we add this as a `centralizedEquivalentPurl` or `langRepoPurl` (name probably needs work) I can get behind this, but the actual `meta.identifiers.purl` must be that of the artefact which may be along the lines of[^1] `pkg:nix/python313Packages.pandas@x.y.z?drvpath=/nix/store/zzzzzzzzzzzzz2y72b9qwi01sz62nhyk-pandas-x.y.z.drv&output=out`

[^1]: https://github.com/package-url/purl-spec/pull/314

---

matrix message (covers a lot of similar ground)
I'd say my problem with this pURL implementation is `python312.pkgs.pip-tools` != `pkg:pypi/pip-tools`
That refers to the artefact that lives in pypi. If we're just fetching a prebuilt wheel off pypi that'd be a closer match but it's still not quite accurate.
There's a nix/nixpkgs pURL being proposed but still in the works.

My understanding of a proper application of pURL for artefacts and vulns is the specific artefacts from pypi, debian, nixpkgs are identified with their own pURLs, there's a mapping between them and their dependencies e.g. `pkg:github/org/repo`
Vulns are raised against `pkg:github/org/repo` and because all those specific releases/artefacts point to that source we know they're vulnerable, unless there's patching in which case you'd produce a VEX attestation or something to specify why the vuln doesn't apply.

The problem with the current nixpkgs implementation, and many current usages of pURL e.g. OSV is they tie vulnerabilities to the resulting artefact which defeats the major benefit of pURL and can often make it worse than CPE (which it shouldn't be)
With CPE you'd have some centrally managed reference to something we might call a piece of software, every package would say "yeah this package matches that CPE" and you'd be able to identify vulns.
The problem is if you pin a vuln to `pkg:pypi/pip-tools` do you also apply it to `pkg:deb/debian/pip-tools`? and `pkg:rpm/fedora/curl`? Or do you just infer `pkg:deb/debian/pip-tools` has some kind of relationship/similarity to `pkg:pypi/pip-tools` so just treat them the same?
Like the reality is for lots of our python packages they pretty much have nothing to do with pypi, we grab the source directly off GitHub and build them ourselves with our own stack. For PyPi in many cases the release is built by the maintainers on their machines or CI then pushed up to PyPi by them.

A good example is I was recently packaging Garak, I grabbed the source, it was using pyproject.toml and said in that config it wanted setuptools, build the project, job done. That's probably very similar to what's in PyPi right? Well they were actually using flit to do their builds they were uploading to PyPi. So in an imaginary scenario where flit was comped and putting malicious stuff in releases `pkg:pypi/garak` would be compromised but a `pkg:nix/nixpkgs/garak` or `pkg:github/nvidia/garak` wouldn't be.

IMO major power of pURL is a common pattern for referring to things and the ability to pin vulns to the actual component that's vulnerable. If there's something wrong with the software project, tie it to the src, if it's a problem with the debian build process tie it only to the deb, you can have the same for nixpkgs (I only lean on debian since there's actually a pURL spec for debs)
