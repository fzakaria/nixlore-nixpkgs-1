From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] stdenv: pURL implementation
Date: Tue, 16 Sep 2025 21:37:12 +0000
Message-ID: <421125.c3300430691@nixpkgs.nixlore.dev>
In-Reply-To: <421125@nixpkgs.nixlore.dev>
References: <421125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421125#issuecomment-3300430691
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It would be good to focus on the code change here.

Every change has a cost. If there is a cost on maintainers, that has to be weighed against the benefits. There has been some hand-waving about what adding pURL would allow, but it’s hard to say whether the false positives (for now) would be worth the trade-off. It also pertains to evaluating whether this is the right solution (see below).

> pURL's use cases are not only vulnerability tracking, it's about SBOM and cross-checking informations. pURL's share some overlaps with CPE but this is not a problem as they both do what they are intended for.

If the purpose of a SBOM is give you information on the software you’re using, how does adding pURL as a meta attribute help accomplish that? It’s not possible to find out the complete set of dependencies from Nix. Even if the vendored dependencies issue is solved, packages can still have dependencies that are effectively invisible until the `.drv` is built.

> There is a discussion about pURL's which point to a nix store, e.g. [Add `nix` package type package-url/purl-spec#314](https://github.com/package-url/purl-spec/pull/314) `pkg:nix/systemd@255.6?drvpath=/nix/store/r34i4md1cmc19392zbbp9ya5nmd0av0k-systemd-255.6.drv&output=dev`. This has to get implemented on both sides, 1) pURL spec and 2) system which may receive uploads and processes them. This is definitely a V2 feature and may address your concern of false positives / true positives. The consumer / the one generating the SBOM may decide on their own what they prefer: CPE or pURL approach. Right now we choose pURL with a slight chance of true positives which are still marked as vulnerable (even with a patch) and may require 5-10 minute of limited research (e.g. search.nixos.org, show derivation, text search for CVE pattern) - but this gives us other advantages (as outlined above)

Given that Nix is input-addressed, I’m skeptical that tracking by store path won’t be an administrative nightmare (since any change to a transitive dependency or the derivation itself will result in a new hash), but I suppose it’s less bad in that at least the pURL will change with an update.
