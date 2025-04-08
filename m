From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "cosmic-comp: remove useXWayland option"
Date: Tue, 08 Apr 2025 09:02:10 +0000
Message-ID: <397040.c2785740049@nixpkgs.nixlore.dev>
In-Reply-To: <397040@nixpkgs.nixlore.dev>
References: <397040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397040#issuecomment-2785740049
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. I apologize for not considering your objection. I assumed since you didn't add to the conversation, you were okay with the change. That assumption was incorrect. Sorry about that.
2. You mentioned ([here](https://github.com/NixOS/nixpkgs/pull/395817#issuecomment-2785700027)) that we hadn't reached the conclusion for why that PR was necessary. In my humble opinion, we did reach a conclusion. That is why 3 approvals were provided and the PR was then merged.

As for the conclusion:
From what I understand, the COSMIC compositor is unaffected by the inclusion or exclusion of the `xwayland` package to it's "build wrapper." That has been proven by the inclusion of tests that disable XWayland support in the module and some of the first-party applications launching perfectly fine. This means that wrapping XWayland in the package definition itself is not necessary.

Another point is that we had _no_ way of _officially_ consuming our packages until we had a NixOS module. That meant, for a release or two, me personally, would like to limit supporting `cosmic-*` packages only in NixOS with the sole consumer being the NixOS module. That is also why we removed the option to "remove some non-core cosmic packages" which is present in Lily's flake.

It's mostly for taking one step at a time. Should that build flag be necessary in the future, I wouldn't object to adding it back in, with whatever default value would make sense.
