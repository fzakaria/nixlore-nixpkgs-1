From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Git: 2.48.1 -> 2.49.0
Date: Sun, 16 Mar 2025 22:23:04 +0000
Message-ID: <385402.c2727681478@nixpkgs.nixlore.dev>
In-Reply-To: <385402@nixpkgs.nixlore.dev>
References: <385402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385402#issuecomment-2727681478
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Switching libraries changed the hashes in the `fetchgit` tests that kept the `.git` directory, so the zlib-ng outputs aren't byte-for-byte identical to the zlib ones. I expect that's fine in the vast majority of cases – changing the dependencies would change the derivation output anyway – but I wouldn't want to assume those changes don't cause more significant issues for at least some packages, so it's probably safer to approach this on a package-by-package basis.
> 
> Breaking `leaveDotGit` FOD hashes seems scary. I know they’re not super reliable to begin with, but I worry about this breaking things silently throughout the tree (outdated FOD hashes aren’t really caught by Hydra) and in external projects. We might want to have `fetchgit` use Git with `zlib` instead when `leaveDotGit` is on?

We've already broken `leaveDotGit` FOD hashes recently, in #372784. Based both on the discussion there, and the fact that (as best I'm aware) nothing has exploded horrendously in the past month, I'm not worried about this change making anything worse than it already is.
