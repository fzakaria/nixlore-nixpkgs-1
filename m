From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] stdenv: pURL implementation
Date: Wed, 24 Sep 2025 00:11:19 +0000
Message-ID: <421125.c3325955163@nixpkgs.nixlore.dev>
In-Reply-To: <421125@nixpkgs.nixlore.dev>
References: <421125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421125#issuecomment-3325955163
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> definitely not, `lib.guessPackageUrl` may work inside nix, but not outside.

You need a Nix evaluator to compute `drv.meta.purl` just as you would for `lib.guessPackageUrl drv`.

> All items additional to `purl` are manually entered ones.

Seems like a bad solution, potentially having known to be bad meta data you can't get rid of.

> I would like to highlight the reverse engineering problem above. How do you want to detect vulnerabilities inside pinned versions like this: https://github.com/NixOS/nixpkgs/blob/nixos-25.05/pkgs/by-name/pd/pdm/package.nix#L15-L21 ?

How would you detect this even with your change? The hard part is not scanning for it, but knowing where to look for this derivation since it is not exposed as a normal attribute. There are many such cases, e.g. for all languages using some kind of vendoring. 

The only way to deal with that is to write [special tools](https://code.tvl.fyi/tree/users/sterni/nixpkgs-crate-holes/default.nix) that make assumptions that a certain subset of nixpkgs adheres to certain conventions.

How *would* adding `purl` next to `homepage` in `meta` solve the problem you are linking?

> Who said that there is just a single entity using this feature? As outlined, big companies have obligations to scan their installations regardless of the nixpkgs security tracker in different ways: license, vulnerability, operational risk (e.g. is this software still maintained, ....).

The needs of any number of “big companies” don't represent the needs of Nixpkgs users and, more importantly, maintainers, is my point.

> question: @sternenseemann Can you please come up with a concrete proposal how vulnerabilities like https://nvd.nist.gov/vuln/detail/CVE-2025-8714 should get detected (without CPE / pURL) and what you propose in order to solve the reverse engineer problems outlined above? Or would you agree that the purl approach in this PR solves actual problems (or parts of it) and is reasonable with the provided information above?

Aren't you saying that the problem is that the vulnerability data *lacks* CPE info, allowing one to easily match this vulnerability? How would this meta data help us if the vulnerability report doesn't contain it? Why isn't conventional matching on package name and version connecting the dots with something as pedestrian as postgresql? You'll have to explain that to me.

I don't have a problem with having purl or CPE meta data (though I have my reservations about the purl design – whatever). I just disagree we should guess purls  *at all costs*. I much rather would have maintainers add this information manually after verifying it – like it works for `meta.cpeParts` (which we already have?!).
