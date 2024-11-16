From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] treewide: migrate to the new rust fetcher
Date: Sat, 16 Nov 2024 09:11:44 +0000
Message-ID: <356385.c2480488609@nixpkgs.nixlore.dev>
In-Reply-To: <356385@nixpkgs.nixlore.dev>
References: <356385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356385#issuecomment-2480488609
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it was a false assumption on my part: I assumed `fetchgit` has `fetchSubmodules` set to `false` by default, just like `fetchFromGitHub`.
It looks like it is not the case: `fetchgit` has `fetchSubmodules = true` by default.

Thanks for reporting the issue, will make a PR.
I checked, there shouldn't be more differences between the defaults of `fetchgit` and how I'm calling `nix-prefetch-git`
