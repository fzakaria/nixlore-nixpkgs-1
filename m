From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Allow customizing fetchurl hashedMirrors
Date: Tue, 23 Sep 2025 23:49:02 +0000
Message-ID: <409010.r3259848212@nixpkgs.nixlore.dev>
In-Reply-To: <409010@nixpkgs.nixlore.dev>
References: <409010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409010#pullrequestreview-3259848212
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> It's currently handled by the same mechanism, and adding an override specifically for it is more work than adding an override for the entire mirror list, all for less functionality. If in the future we want to get rid of non-hashed mirrors entirely, this PR doesn't make it any more difficult to do.

I have to disagree with that:
- Making only `hashedMirrors` overridable is not substantially harder than making all `mirrors` overridable, see suggestion below
- The goal should not be to have the most functionality, but to have functionality according to what we need. And @jherland [confirmed](https://github.com/NixOS/nixpkgs/pull/409010#issuecomment-2894481840) that they only need `hashedMirrors` to be overridable:
  > The customizations we want to apply to the mirror list include e.g. replacing `hashedMirrors = ["https://tarballs.nixos.org"]` with `hashedMirrors = [COMPANY_INTERNAL_MIRROR]`.
- This PR in its current state _does_ make it harder to get rid of non-hashed mirrors in the future, because it introduces a public interface for them, which comes with expectation of stability and deprecation periods, which does require maintenance and consideration to handle properly.

So, I think we should just expose an override interface for `hashedMirrors`, which is also a great step towards avoiding conflation with `mirrors`. The fact that those are specified with the same attribute set is really just an implementation detail anyways, it's not fit for an interface.

If there is also a requirement to override non-hashed `mirrors` (now or in the future), a separate PR would be more appropriate to not conflate the discussions of the two any more.

PS: I'd like to refer to [C4](https://rfc.zeromq.org/spec/42/), which I hope to see used more, point 2.3.2:
> A patch SHOULD be a minimal and accurate answer to exactly one identified and agreed problem.
