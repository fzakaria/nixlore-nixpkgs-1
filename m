From: "sdht0" <sdht0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Move xorg packages to own files
Date: Tue, 12 Mar 2024 15:53:21 +0000
Message-ID: <262669.c1991989494@nixpkgs.nixlore.dev>
In-Reply-To: <262669@nixpkgs.nixlore.dev>
References: <262669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262669#issuecomment-1991989494
X-GitHub-Login: sdht0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added an update script for the xorg packages at #293704 based on https://github.com/NixOS/nixpkgs/issues/207978#issuecomment-1782205219. It updates all the tarballs, runs the perl script once to regenerate the nix expressions, and then commits the changes.

When there are multiple package updates, the nix file is changed all at once. So unless we do a interactive commit hunk by hunk (manual labor), all the updates will be present in a single commit. But as @trofi [pointed out](https://github.com/NixOS/nixpkgs/pull/294012#issuecomment-1986531811), this might not be ideal wrt bisecting and reverting a single package if things break.

Can we go ahead with this PR or equivalent?

Maybe the perl script could still be used to automatically generate the expressions (for instance still useful for discovering new dependencies as in my PR), but to different files instead of a single one? This would enable regenerating each package individually when there is an update. Currently, a fresh run of the perl script downloads >200 tarballs, even if most are the same as the last run.
