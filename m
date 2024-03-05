From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {citra,yuzuPackages}: remove package
Date: Tue, 05 Mar 2024 13:20:50 +0000
Message-ID: <293312.c1978764829@nixpkgs.nixlore.dev>
In-Reply-To: <293312@nixpkgs.nixlore.dev>
References: <293312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293312#issuecomment-1978764829
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Now, it is true that (as the link above says) Hydra will not delete source codes due to the fact that old project sometimes disappear, but I think it is meant in the case someone checks out an old version of nixpkgs, not for making it possible to leave a dead package in nixpkgs' HEAD.

AFAIK this decision is by design, and not only for checkouts of older versions of nixpkgs, but because this is the only way to ensure reproducibility. I can't find the source for this though, so I may as well be misremembering.

Anyway, I support the decision to delete any version of `citra`/`yuzu` that has no upstream. The fact that they have no upstream can causes a bunch of other issues that is not related to code availability, e.g.: who is going to fix build issues once we bump `glibc`, `gcc` or whatever else? Without the source code available upstream this task would be difficult (of course, not impossible, but it is more work than it should be).

Also, while the decision may be premature, I also don't want to add any of the forks that are appearing right now since they may or may not gather enough popularity. Once we have a clear winner I think we can reintroduce it without much issues. The code for the derivations will be preserved forever in Git anyway, so it should be easier to grab the old diffs and restore.
