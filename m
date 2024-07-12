From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] k3s: use nixosTests.k3s as source reference for tests + minimal refactor
Date: Fri, 12 Jul 2024 21:22:21 +0000
Message-ID: <326575.c2226371517@nixpkgs.nixlore.dev>
In-Reply-To: <326575@nixpkgs.nixlore.dev>
References: <326575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326575#issuecomment-2226371517
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Actually I see this failure already on the PR to update maintainers to use the team, so maybe it was introduced by #275180 but that didn't trigger passthrough tests?

I think, what happened was, the failing pass-through test was not triggered in #275180 because K3s package didn't have a reference for it in that PR. On my host I could not see the failure, as it was a data race and my host was too capable for it to show.
#326542 fixed the test reference, but we hadn't waited CI long enough for all architectures to complete, CI could have triggered such failure there. But did not. Here (#326575), we waited and it showed, but error wasn't from here. Still. Phew! I think we got it!

Thanks everyone for the collaboration!
