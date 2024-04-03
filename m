From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: new meta attr for source code repository
Date: Wed, 03 Apr 2024 18:54:21 +0000
Message-ID: <293838.c2035357333@nixpkgs.nixlore.dev>
In-Reply-To: <293838@nixpkgs.nixlore.dev>
References: <293838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293838#issuecomment-2035357333
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Aborts can be catched outside Nix.

with great difficulty, yes.  instead of just doing `nix eval --json nixpkgs#somepackage.meta` to extract every metadata field at once, you instead need a seperate `nix eval` command for ever metadata field, increasing the number of required procs tenfold.

> treewide + shell scripts, like the by-name migration

link? i can't find any evidence of any sort of automatic by-name migration, and there are still a lot of packages using the category hierarchy.

that seems like it would encounter a ton of problems, from constant merge conflicts to unusual syntactic constructions.  this would almost certainly end up being more work than the runtime approach, which has already had most of the required work completed.

even if we did somehow manage that, requiring new packages to specify the field (meaning reviewers need to inform new contributors about it) would still be a lot of work in the future.
