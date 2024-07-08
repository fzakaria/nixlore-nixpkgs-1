From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: remove __attrsFailEvaluation, buildHaskellPackages, and generateOptparseApplicativeCompletions special cases
Date: Mon, 08 Jul 2024 22:36:13 +0000
Message-ID: <324691.c2215465673@nixpkgs.nixlore.dev>
In-Reply-To: <324691@nixpkgs.nixlore.dev>
References: <324691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324691#issuecomment-2215465673
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the comment @maralorn.

> This is all new to me, but I read up on it a bit. My impression is, that setting `__attrsFailEvaluation` is more or less equivalent to adding that attribute name to `excluded-attrnames-at-any-depth`. 

As I see it, there are currently three possible ways of making `nix-instantiate --eval --strict --json pkgs/top-level/release-attrpaths-superset.nix -A names` work in the presence of attrsets which are recursive (normal, not a problem) or malformed (a problem, should be worked on.)

1. `__attrsFailEvaluation`. This is the most targeted and least action-at-a-distance. It means that this specific attrset should not be considered any further. It's still not great, and if a solution were found that allowed detection of recursive attrsets, it could be deleted.

2. `excluded-toplevel-attrs`. This is the next most targeted. It's functionally identical to adding `__attrsFailEvaluation` to the named attribute in `pkgs/top-level/all-packages.nix`. Personally speaking, I would prefer this since marking specific names as being special in this one file is very action-at-a-distance.

3. `excluded-attrnames-at-any-depth`. This is the least targeted. If any name in any attrset ever matches something in this list, it won't be followed. It's the equivalent of marking _every possible attrset with that name_ as having a `__attrsFailEvaluation` key.

After having investigated this PR and its aims, I come away with the preference stack as follows:

1. Nothing. If it's possible to leave things alone, do that. `@amjoseph-nixpkgs`'s comments reflect that: "If you can find a way to remove any of these entries without causing CI to fail, please do so."
2. `__attrsFailEvaluation`. This is targeted to one specific attrset.
3. `excluded-toplevel-attrs`. This is targeted to the top-level attrset only.
4. `excluded-attrnames-at-any-depth`. This is the biggest and most indirect tool, and should be reserved for special and well-marked cases only.

> However am-joseph seemed to be mostly concerned about eval speed and adding attrnames to `excluded-attrnames-at-any-depth` must be `O(nixpkgs)`.

Based on the comments that he left, I think that eval speed was important, but comprehensiveness was more important; he left the remark that "If you can find a way to remove any of these entries without causing CI to fail, please do so." on every one of these exclusion mechanisms.

> For `buildHaskellPackages` it seems that putting it in `excluded-attrnames-at-any-depth` might be prudent, but why then keep the `__attrsFailEvaluation`?

They are fairly equivalent. I think we could concoct scenarios were adding it to `excluded-attrnames-at-any-depth` would exclude things that the `__attrsFailEvaluation` addition would not, but yeah, they're mostly equivalent. I preferred to leave the `pkgs/development/haskell-modules/default.nix` line since it was less action-at-a-distance than the `excluded-attrnames-at-any-depth` change.

> For the optparse wrapper, your last snippet seems to suggest we can get away without disabling its eval at all?

That's correct.
