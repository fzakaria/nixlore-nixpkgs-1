From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] testers.hasPkgConfigModules: fix bug in `versionCheck` handling
Date: Sun, 12 May 2024 18:52:19 +0000
Message-ID: <311069.c2106343159@nixpkgs.nixlore.dev>
In-Reply-To: <311069@nixpkgs.nixlore.dev>
References: <311069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311069#issuecomment-2106343159
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I didn't bother with a warning, but if we're going to warn, we should be careful not to cause warning fatigue.

Not sure what you mean, I fixed the extent conditional but didn't add a new warning?
Or did you mean in the tester's log output, rather than a nix-level warning

Right now, callers won't normally see the version-mismatch messages because they are only part of the tester's build log, and not displayed unless the test fails.  I added 43efaaaae80c77e81145067c0b2b57109dd0b33d to make it clear that those version mismatches are not test failures (unless `versionCheck` is true)

I had some thoughs how to gently push callers towards using `versionCheck`, but that seems out-of-scope for this bugfix PR... and for the 24.05 release cycle TBH
