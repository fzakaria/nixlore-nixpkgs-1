From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] stdenv: pURL implementation
Date: Sat, 20 Sep 2025 23:15:49 +0000
Message-ID: <421125.c3315355719@nixpkgs.nixlore.dev>
In-Reply-To: <421125@nixpkgs.nixlore.dev>
References: <421125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421125#issuecomment-3315355719
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am very sceptical that just adding computed values to `meta` based on already available information is worth it.

its not, i may ask you to be a bit patient. I found an issue in the perl pURL implementation where additional information (namespace) is required. But i did not found the time for the fix yet.

In addition here are some "if then else" coding examples, which nobody wants:

`libpwquality -> pkg:libpwquality/libpwquality@libpwquality-VERSION`
you just get this information once you access libpwquality.src.rev, libpwquality.version is not sufficient

`jq -> pkg:github/jqlang/jq@jq-1.8.1`
fetchurl is used, no extraction possible. In addition drv.version is not sufficient, as it is "jq-1.8.1"

`popt -> pkg:github/rpm-software-management/popt@popt-1.19-release`
fetchurl is used, no extraction possible. In addition drv.version is not sufficient, as it is "popt-1.19-release"

> In effect, the change presented here could be replaced by a `lib.guessPackageUrl` function.

definitely not, `lib.guessPackageUrl` may work inside nix, but not outside. You may try tools which work similar like this: https://nmattia.com/posts/2019-10-08-runtime-dependencies/

e.g. nixtract which recursively analyzes nested derivations to gather such informations / tree's. Result: analysis may take high 2 digit amount of minutes to reverse engineer this information.

In addition there are tremendeous amount of discussions because of the need doing reverse engineering / lack of meta informations: https://github.com/NixOS/nix/issues/13564

> There is also no way to distinguish between manually entered or confirmed pUrls and automatically inferred ones.

there is now, as outlined in the comments above with the chrome example. `purl` is the automatic inferred one, which can get extended as part of `purls` list. All items additional to `purl` are manually entered ones.

> The changelog entry also suggests to me that the idea here is to create the precedent that every package should have a pUrl and then expect maintainers to actually correct the entries lest their package have incorrect or at least suboptimal meta data.

Yes, as part of the list enhancement (chrome example) i made it a bit more clear, since the implementation changed over time and the release note text is already 2 months old. Default strategy: rely on drv.src

> purls benefit different users of Nixpkgs to a different degree, so I'm very much concerned about the question of maintenance. Throwing around the Nixpkgs Security Tracker is hardly an argument as it isn't finished yet, doesn't use purls and it is unproven that it would need purls for anything (in fact it could _easily_ do the same computation as proposed here since it is Nixpkgs specific).

I would like to highlight the reverse engineering problem above. How do you want to detect vulnerabilities inside pinned versions like this: https://github.com/NixOS/nixpkgs/blob/nixos-25.05/pkgs/by-name/pd/pdm/package.nix#L15-L21 ?

Who said that there is just a single entity using this feature? As outlined, big companies have obligations to scan their installations regardless of the nixpkgs security tracker in different ways: license, vulnerability, operational risk (e.g. is this software still maintained, ....).

My employer / I built a such a vulnerability check integration through an SBOM in combination with a proprietary database. The implementation is far away from being ok, but it detected e.g. https://nvd.nist.gov/vuln/detail/CVE-2025-8714 / https://github.com/NixOS/nixpkgs/pull/433756 - where there is no CPE attached. (Our current way of guessing is so fragile, e.g. analyse the derivation name “python3.12-setuptools“ which starts with “python3.12-“ == pkg:pypi/setuptools)

Such databases will be obsolete once https://github.com/CVEProject/cve-schema/pull/407 is broadly used - there is an explanation in the PR which problems arise with the existing approaches.

question: @sternenseemann Can you please come up with a concrete proposal how vulnerabilities like https://nvd.nist.gov/vuln/detail/CVE-2025-8714 should get detected (without CPE / pURL) and what you propose in order to solve the reverse engineer problems outlined above? Or would you agree that the purl approach in this PR solves actual problems (or parts of it) and is reasonable with the provided information above?
