From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: migrate packages to pkgs/by-name, take 1
Date: Sun, 10 Nov 2024 02:03:42 +0000
Message-ID: <354531.c2466547460@nixpkgs.nixlore.dev>
In-Reply-To: <354531@nixpkgs.nixlore.dev>
References: <354531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354531#issuecomment-2466547460
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that we could automatically rebase PRs but it would have consequences (e.g., breaking commit signatures). It seems like a lot of the conflicting PRs already involve a manual move to `by-name`, which would be trickier to handle (e.g. do we just drop the resulting empty commits? if they include formatting too as some of them do, the resulting commit message would become inaccurate and there’s no good way to automate fixing that)… maybe an approach avoiding touching packages with in‐flight PRs would have been better. OTOH, it would also probably have stretched out the process longer as we keep batching up packages that had fallen inactive over time, and increased the amount of active packages that need someone to manually migrate them.

Not sure if this was the right call or not – it seemed like the migration plans had stalled out for long enough, and the obligatory “move to `pkgs/by-name`” commits were so ubiquitous, that the time had come to bite the bullet and get it over with, but I’m open to feedback. It’d probably be even more disruptive to revert at this point, though, so it would probably just constitute lessons for next time…
