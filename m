From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Migrate from PCRE to PCRE2
Date: Sat, 11 Jul 2026 19:00:01 +0000
Message-ID: <356387.c4948385063@nixpkgs.nixlore.dev>
In-Reply-To: <356387@nixpkgs.nixlore.dev>
References: <356387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356387#issuecomment-4948385063
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * haskellPackages.pcre-light [@NixOS/haskell](https://github.com/orgs/NixOS/teams/haskell)
> 
> * haskellPackages.regex-pcre [@NixOS/haskell](https://github.com/orgs/NixOS/teams/haskell)

Not much we can do about these purely from a Nixpkgs perspective. There is no option to drop these packages from Nixpkgs, because the package set is auto-generated. Either upstream will support PCRE2 or not. Once you're ready to drop `pcre`, run `maintainers/scripts/haskell/regenerate-hackage-packages.sh` and the packages which need `pcre` should be replaced with `null`. They will fail to build and then eventually be marked as broken automatically.

That being said, for `regex-pcre` there was https://github.com/haskell-hvr/regex-pcre/issues/1, which points at `haskellPackages.regex-pcre2` as the alternative. `pcre-light` has this very recent upstream issue: https://codeberg.org/daniel-casanueva/pcre-light/issues/19 - so there will possibly be support eventually.

I could not immediately figure out whether any (transitive) reverse dependencies of the older `regex-pcre` are still important to us - I'd be curious to see the rebuild list on a PR actually dropping the package.

TLDR: The two haskell packages should not be blocking the removal of `pcre`.
