From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Investigate failing PR check (check-by-name)
Date: Thu, 29 Feb 2024 00:06:33 +0000
Message-ID: <289649.c1970139710@nixpkgs.nixlore.dev>
In-Reply-To: <289649@nixpkgs.nixlore.dev>
References: <289649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289649#issuecomment-1970139710
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> as long as the mass-renaming has not landed anywhere, violating by-name rules does not cause real problems yet.

That's entirely orthogonal. The automated renaming won't have any effect on the checks.

> (I am not sure what is the true situation with the multi-versioned packages, to be honest, but I am kind of waiting for what the mass-migration PR will do with them… because I am not 100% sure everything is settled right now)

That is the one unanticipated edge case. My recommendation for now is to refactor the multiple versions such that the `pkgs/by-name` check doesn't trigger, see https://github.com/NixOS/nixpkgs/pull/287918#issuecomment-1939243084.

The automated migration won't touch such packages, it's smart enough to detect when two packages depend on the same file. Once the automated migration code is in place though, I'm considering weakening the new package check to only complain when the new package could be migrated automatically. So this means new versions of packages would still be allowed in `all-packages.nix`, therefore resolving this well enough.

---

For now, you can check out https://github.com/NixOS/nixpkgs/pull/290743 for some improved error messages.
