From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloud{28,29}Packages: update; revamp generation script
Date: Sat, 20 Jul 2024 10:39:46 +0000
Message-ID: <326947.c2241081429@nixpkgs.nixlore.dev>
In-Reply-To: <326947@nixpkgs.nixlore.dev>
References: <326947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326947#issuecomment-2241081429
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, this change feels a bit off and I'm considering to propose a revert now.

Didn't the old update script ignore prereleases? I now get contacts 6.0 __rc1__ and a nightly release for maps.
Since this was never discussed here, I can assume that this is a regression?

That said, I don't think that a hacky bash script is the best option here. What is the current issue even?
Did someone even investigate what was wrong with nc4nix? There weren't any changes code-wise, so it might've been a force-pushed release?

Also, how do we want to proceed with stable backports? Given that Nextcloud discloses vulnerabilities a few weeks after the release, we should still backport Nextcloud. But now I have to do it manually because

* all hashes changed and there are conflicts
* we probably don't want nightly app releases on stable

cc @dotlambda @pyrox0
