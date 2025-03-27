From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix typo
Date: Thu, 27 Mar 2025 10:49:46 +0000
Message-ID: <393417.c2757583763@nixpkgs.nixlore.dev>
In-Reply-To: <393417@nixpkgs.nixlore.dev>
References: <393417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393417#issuecomment-2757583763
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I *think* the intent was indeed `letter`, but the fact that we're not sure is a clear indication that this paragraph is just confusing ;). I'm not even sure I agree "added dependencies being effect-free" - at the very least IMO it introduces more confusion than it clears up.

I'd be OK with merging this as-is, but if you have the energy I think it would be even better to replace this paragraph. Perhaps something along the lines of:

"The setup hook mechanism is powerful, but should be used sparingly: because all setup hooks are executed in the context of the downstream build, the build sandbox doesn't prevent setup hooks from different dependencies from interfering with each other (or with the main downstream build). Setup hooks must be carefully written to avoid such hard-to-diagnose issues."

I think only the setup hooks from direct dependencies are ran, and not those from transitive dependencies, right? That might be worth mentioning in the previous paragraph. I wonder if the scenario of the same setup hook running multiple times is really so common that it deserves an explicit mention?
