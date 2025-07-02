From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/54] cmake: 3.31.7 -> 4.1.1
Date: Wed, 02 Jul 2025 11:56:48 +0000
Message-ID: <394444.c3027597449@nixpkgs.nixlore.dev>
In-Reply-To: <394444@nixpkgs.nixlore.dev>
References: <394444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394444#issuecomment-3027597449
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW this is still on the radar and has been discussed recently in the Staging room on Matrix. Sorry for the radio silence here, it’s just a matter of people having limited time to devote to this stuff right now and Hydra being busy. This kind of update is one of the trickier ones to land without gumming up our processes entirely.

I think we’re agreed that the correct way forward is to set up a Hydra jobset with the bump and the long‐problematic `fixCmakeFiles` hook removed and work on triaging the regressions before sending this to `staging`. IIRC, the immediate blocker there is that CMake itself fails to build without `fixCmakeFiles` and nobody yet put the effort into figuring out why. If you felt like putting energy into dropping the hook and figuring out how to get CMake itself to build in this PR, it’d probably reduce the inertia of getting the jobset set up, but otherwise hopefully someone will have the time for it soon.  If you felt like joining us on Matrix to help with a triage effort then it would be a great help too, but you’ve already done a lot of work here so don’t feel obligated.

BTW, I think `-DCMAKE_POLICY_VERSION_MINIMUM=3.5` is still deprecated/produces warnings. Gentoo (among probably others) has been working on this transition and is setting 3.10, which I believe is the lowest that CMake haven’t indicated intent to deprecate. We should probably follow suit to avoid doing all of this again any time soon (though hopefully we won’t need `xcbuild` for too much longer now that Swift Build exists).

The `toml11` bump probably [still breaks the build of Nix itself](https://github.com/NixOS/nix/issues/11441) and pinging on that issue hasn’t produced results so far. But we can deal with that problem later; it shouldn’t be a blocker for the jobset.
