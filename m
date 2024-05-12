From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] testers.hasPkgConfigModules: fix bug in `versionCheck` handling
Date: Sun, 12 May 2024 19:45:08 +0000
Message-ID: <311069.c2106355589@nixpkgs.nixlore.dev>
In-Reply-To: <311069@nixpkgs.nixlore.dev>
References: <311069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311069#issuecomment-2106355589
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Or did you mean in the tester's log output

That's what I meant, yeah.


> callers won't normally see the version-mismatch messages because they are only part of the tester's build log,

Users of the package won't, but maintainers and contributors to the package will, and they won't easily understand what's going on.




> I had some thoughs how to gently push callers towards using `versionCheck`, but that seems out-of-scope for this bugfix PR... and for the 24.05 release cycle TBH

Interesting. I agree that we should first fix the error behavior, but I don't think we should trade it for a release that causes warning fatigue. Maybe remove the message altogether when the version check is disabled? Then we can merge that and add a helpful message without hurry.
