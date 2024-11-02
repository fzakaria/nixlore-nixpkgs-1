From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages: don't depend on setup hooks' bash eval
Date: Sat, 02 Nov 2024 12:39:28 +0000
Message-ID: <352976.c2452977858@nixpkgs.nixlore.dev>
In-Reply-To: <352976@nixpkgs.nixlore.dev>
References: <352976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352976#issuecomment-2452977858
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On a serious note, my opinion is we should not be changing the semantics of such an old variable, we need a new name, and maybe we deprecate the old with a warning.

Yes, that's the plan. The idea is to create a `pytestFlags` variable with proper structuredAttrs support now, then migrate all uses of `pytestFlagsArray` to `pytestFlags`, but keep `pytestFlagsArray` for a little longer in the old form.

This PR is just a preparation to make the change from `pytestFlagsArray` to `pytestFlags` easier to do - because all the special cases should have been dealt with already.

---

Regarding `setupPyBuildFlags` and `setupPyGlobalFlags` I think we can just break them after this PR is done. There were only one or two expressions depending on that behavior, so the blast radius should be very small here.

> I'm slightly concerned that with this and with the previous `__structuredAttrs`-related changes we're walking into the territory we might accidentally make composing expressions from different nixpkgs releases impossible. To my knowledge, we don't even use any versioning for the setup-hook system?

Uhm, isn't that the case with **every** change to stdenv / any hook etc.? I think the expectation to be able to put an expression into a different nixpkgs version and have it work is unreasonable in the general case. Although... external overrides are exactly that, right? Hm....
