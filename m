From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libressl_4_3: drop
Date: Sat, 12 Dec 2026 00:32:28 +0000
Message-ID: <598416.c7640121953@nixpkgs.nixlore.dev>
In-Reply-To: <598416@nixpkgs.nixlore.dev>
References: <598416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598416#issuecomment-7640121953
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This should have already been dropped in time for our 26.11 release given that it isn't going to be supported through it's entire lifetime.

We did switch the default to 4.4 before 26.11 for this reason.

If there should not be packages in a stable release that will not be supported for the entire lifetime, then one way to do that is to prune those packages from the stable branch shortly after it forks from unstable, but before the release. But I’m not aware we do that for anything else?

> The downside i see with dropping it now on unstable is that it's going to be harder to keep up to date on stable. If that is something we want to do.

If it’s on unstable it’s easy for me to keep it up to date and we can backport the update. If it exists only in 26.11 then it can’t be done with a backport yeah.

Actually, should this PR just target 26.11 then, if we care about not having a package there that will reach its EOL a month before 26.11 itself does? That is a small breaking change in theory, but there are no users in tree anyway. Removing it from unstable only makes matters worse for 26.11, and on unstable there is no problem, we’ll drop the package there when it reaches EOL next May.
