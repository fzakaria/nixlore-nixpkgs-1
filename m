From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: fix `hardeningEnable` with `__structuredAttrs = true;`
Date: Sat, 02 Nov 2024 14:28:29 +0000
Message-ID: <353131.c2453008245@nixpkgs.nixlore.dev>
In-Reply-To: <353131@nixpkgs.nixlore.dev>
References: <353131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353131#issuecomment-2453008245
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hm. We have an ongoing effort for a few months now to try to make as much of the bash code work with both structuredAttrs on and off - without putting structuredAttrs checks all over the place. Started in #318614, tracked in #205690.

So, my gut feeling is that with this being effectively a release blocker and an approach existing to solve this without a full rebuild, I think we should go that way (unless the RMs are sure that a full rebuild is OK and are willing to delay the release if it doesn't work out -- but the state postgresql is currently in is not acceptable for a stable release IMHO).

That said, see 1e84a7fb95ba8770aca373efd95d1dc87ceef432 for even more shortcomings. I'm willing to follow up with a changes in the bash code and a revert of the Nix changes after branch-off[1].

> I think we want to avoid a performance regression for PostgreSQL for the release.

I think missing compiler hardenings is also a big no no.

> I think that can just go in staging, we’re rebuilding stdenvs next cycle anyway…

As long as we're willing to delay 24.11 if we get delays in stabilizing staging, I'm fine with that as well.
I'll prepare a patch that solves this on bash-level.

[1] I've been helping with earlier __structuredAttrs efforts already, so good to see that there's a tracking issue - I guess I may take a look if I can help.
