From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {citra,yuzuPackages}: remove package
Date: Wed, 13 Mar 2024 11:08:05 +0000
Message-ID: <293312.c1994127648@nixpkgs.nixlore.dev>
In-Reply-To: <293312@nixpkgs.nixlore.dev>
References: <293312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293312#issuecomment-1994127648
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I support the decision to delete any version of `citra`/`yuzu` that has no upstream. The fact that they have no upstream can causes a bunch of other issues that is not related to code availability, e.g.: who is going to fix build issues once we bump `glibc`, `gcc` or whatever else? Without the source code available upstream this task would be difficult (of course, not impossible, but it is more work than it should be).

I fully agree that this is a problem.

What I do not agree on is that a package must be removed due to such a problem. For the time being, Yuzu builds for anyone who can access cache.nixos.org which is practically everyone.

Besides, we have lots of packages where the source isn't available anymore (or never was, proprietary software anyone?).  
We should strive towards having available sources (that's why we have the mirrors infrastructure) and not doing so warrants potentially marking a package as problematic but *removal* is a complete overreaction IMHO.

Some of our packages that have *far* worse issues than the upstream source having died that are still in the tree and don't hurt anyone.

> Also, while the decision may be premature, I also don't want to add any of the forks that are appearing right now since they may or may not gather enough popularity. Once we have a clear winner I think we can reintroduce it without much issues. The code for the derivations will be preserved forever in Git anyway, so it should be easier to grab the old diffs and restore.

I'm similarly cautious but it doesn't really matter as we don't have to trust the forks for this purpose specifically. Because they contain all the previous revisions, we'd treat them as a mirror and simply lock the srcs to the specific revisions they would have pointed at before. It'd just be a different URL that serves the same content; hash would stay the same.

***

I'd certainly not have this reach the stable channel (absolutely no good reason for the breakage) and will propose to revert this.

How to handle "the Yuzu issue" requires a bit more discussion still and I see no point in removing it this soon already because it might potentially cause minor issues *years* down the line.  
Once we reach the point where Yuzu causes *actual* issues affecting real users, *then* we can start thinking about removing it. Though even then marking the package with a harsher warning or requiring its source to be manually added to the Nix store would be the appropriate action, not removal.  
At that point, we'll likely have an established continuation of the project too.
