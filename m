From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PR-based workflow for periodic merges
Date: Mon, 27 Apr 2026 00:46:54 +0000
Message-ID: <424345.c4323469526@nixpkgs.nixlore.dev>
In-Reply-To: <424345@nixpkgs.nixlore.dev>
References: <424345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/424345#issuecomment-4323469526
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m no longer sure if the exact mechanism I proposed here is the ideal way to do this, but in light of [GHSA-67f2-674w-6g63](https://github.com/NixOS/nixpkgs/security/advisories/GHSA-67f2-674w-6g63), I do think we ought to do something along these lines, and have added it to https://github.com/NixOS/org/issues/246 accordingly; cc @NixOS/nixpkgs-ci again (to pick up new members).

The staging branches are the primary merge‐based “development” branches that people can still push to directly, which also led to an accidental push recently. Manual merge conflict resolution commits are opaque, basically never get reviewed, and would be a great place to hide evil stuff. The UX of doing them is also, in my view, pretty clunky, especially the zero‐detail notifications that merges failed in https://github.com/NixOS/nixpkgs/pull/105153.

I have some ideas of varying wildness for how we could reduce or eliminate these merge conflicts arising in the first place, some of which I’ve talked about on Matrix; those might be beneficial for other reasons too. But I’m not terribly picky about what we do here as long as it’s an improvement over the status quo.
