From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Non deterministic build failure: zynaddsubfx
Date: Sun, 03 Nov 2024 22:52:26 +0000
Message-ID: <353482.c2453607161@nixpkgs.nixlore.dev>
In-Reply-To: <353482@nixpkgs.nixlore.dev>
References: <353482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353482#issuecomment-2453607161
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm actually it's not so simple to backport, it requires updating one of the submodules too.

@itepastra ~It seems like that patch ends up in an infinite loop, since it won't break if it succeeds~ Looks like you updated the condition. Although even with that change, I think a potentially hanging test would be worse than a failing test. Maybe it would be more reliable if we added a condition for the number of retries, but I think it'd be simpler to just disable it until the next release.
