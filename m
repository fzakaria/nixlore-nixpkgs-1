From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/54] cmake: 3.31.7 -> 4.1.1
Date: Thu, 09 Oct 2025 14:53:15 +0000
Message-ID: <394444.c3386208413@nixpkgs.nixlore.dev>
In-Reply-To: <394444@nixpkgs.nixlore.dev>
References: <394444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394444#issuecomment-3386208413
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Although it seems like it would apply to any minimum version you choose to enforce with a patch

No, because a patch or `substituteInPlace --replace-fail` will fail to apply, thus not accidentially downgrading the version later. It will be an explicit build failure exactly describing what went wrong, instead of silently doing potentially some wrong thing that ends up hard to debug.

> What I question is to force this change onto master with very little warning

I don't see what is being forced on master? The review surely not, these reviews happen to PRs *not yet on master*. The cmake PR also was a draft for half a year, and after merging it took close to another month to reach master.

> don't we have designated package maintainers?

Yes, and we do not have good infra to notify them of failed packages beyond having the packages fail and users complain. While not ideal, that does have its upsides too: We have many maintainers that are only active on paper, and many packages that are effectively unmaintained as a result. Occasionally we can go and just remove packages that were broken a while ago without anyone caring/noticing.

> Couldn't we have had hydra do a full build with cmake 4.x and generate a comprehensive list of everything that breaks

Yes, and with more willing participants this is what we would have liked to do. However, this only works if there is someone stewarding the project and managing the dedicated hydra jobset. Very few people have the skills required, and all of them were occupied with different things until recently. Doing this now would mean cmake 4 would not make it into 25.11, but we don't want to keep the EOL cmake 3 around. So that just was not viable anymore this late in the release cycle.

> open a bunch of issues assigned to people best equipped to deal with them

this is wishful thinking. Sure would be nice, but experience tells many of the packages being broken by build system upgrades are entirely unmaintained.

> Couldn't all of that have happened without breaking everyone's systems for a few days?

I want to note updates are blocked, but the systems are not broken. They do work as expected, they just currently can't update. This is a very different thing. Not ideal, of course: Security fixes are being held up in those updates too. But it should not block anyone from doing productive work with their devices.
