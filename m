From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `pythonCatchConflictsHook` has exponential time complexity
Date: Sat, 20 Apr 2024 18:21:37 +0000
Message-ID: <305599.c2067748759@nixpkgs.nixlore.dev>
In-Reply-To: <305599@nixpkgs.nixlore.dev>
References: <305599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305599#issuecomment-2067748759
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This doesn't affect conflict detection, but will make the error output only print one out of possibly multiple dependency chains that lead to the conflicting package. If this is an acceptable solution, I have an implementation that I can submit as a PR.

Thanks for the well-written report. I think your first solution sounds good. The trade-off of making it slightly more annoying to enumerate all dependency changes is worth the simpler implementation IMO. Having conflicts between more than 2 instances of the same package should hopefully be a not-too-common case.
