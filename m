From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Move `lib` to a separate repository
Date: Fri, 14 Feb 2025 05:32:29 +0000
Message-ID: <381862.c2658323910@nixpkgs.nixlore.dev>
In-Reply-To: <381862@nixpkgs.nixlore.dev>
References: <381862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/381862#issuecomment-2658323910
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > be cloned, with all lib-related development happening in that new repository and then mirrored back into nixpkgs?
> 
> Yes that's the plan.
> 
> > how will all the changes made in the separate repository be synced back into nixpkgs?
> 
> Automation magic 🧙
> 
> But oh right, didn't answer this yet
> 
> > I think I am mostly curious about the detail of how the syncing will work - if new interfaces are added to lib, how long will it be before they can be used in nixpkgs, for example? ("immediate" automated commits to master? automated PRs daily, weekly, ...? would such PRs be merged automatically, or require review?) and would it become more difficult to test (parts of) nixpkgs against a given lib change?
> 
> My first thought was to sync it immediately with an automated commit, but I guess we should at least run Nixpkgs CI, so we should have PRs. And at that point I think doing a weekly PR that gets automatically merged if CI passes would be best.

With weekly merges, I can see some gridlock that comes up if someone wants to rely on new lib functionality.


EDIT: regarding things to look at, [Project Ekala](https://github.com/ekala-project/) might be interesting to look at regarding splitting `nixpkgs`.
