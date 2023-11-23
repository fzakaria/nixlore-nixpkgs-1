From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Ensure all jobset attributes evaluate, and check that in CT
Date: Thu, 23 Nov 2023 23:46:10 +0000
Message-ID: <269356.c1825000693@nixpkgs.nixlore.dev>
In-Reply-To: <269356@nixpkgs.nixlore.dev>
References: <269356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269356#issuecomment-1825000693
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I too dislike `recurseIntoAttrs`, particularly because it has magical effects on `nix-env` (i.e. the interpreter).

`recurseForRelease` is temporary; I would like to see it removed after the following events happen:

1. It becomes possible to walk the `all-packages.nix` tree without eval failing (this PR)
2. We add CI which prevents people from merging changes that break (1) (also this PR)
3. We encourage package maintainers to fix their broken eval and remove `recurseForRelease={true,false}` flags from their packages.
4. We deprecate `recurseForRelease`
5. We remove `recurseForRelease`

Essentially `recurseForRelease` was a way for me to do 1 and 2 without deep invasive changes into other peoples' packages, like totally restructuring them.

The intended semantics of `recurseForRelease` are that an attrpath rooted at `pkgs` is part of the unfiltered release jobset iff:
- The attrpath leads to a value for which `isDerivation` is `true`
- No proper prefix of the attrpath has `recurseForRelease=false`
- Any proper prefix of the attrpath which leads to a value for which `isDerivation` is `true` also has a subattribute `recurseForRelease` with the value `true`
  - This is, unfortunately, necessary because there are Hydra release jobnames which have proper prefixes which are attrnames of derivations (wtf).
- No attrname in the attrpath belongs to the [list of forbidden attrnames](https://github.com/NixOS/nixpkgs/pull/269356/commits/7477b7a2bc161ccc47fac9f062d16f5cb016132b#diff-fce201b8ccdd5d232a9d7f78487c50e904146367d4094552cda6bd3078ac2021R48-R74).
  - I admit that this list is gross; I would like to shrink it, ideally to the empty set.  But it is a *lot* of work.  It's also the kind of work that is easily undone if we don't have CI requiring that the jobset tree can be walked.

I will add a comment with the above semantics.
