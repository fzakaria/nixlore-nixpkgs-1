From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {citra,yuzuPackages}: remove package
Date: Wed, 13 Mar 2024 16:11:44 +0000
Message-ID: <293312.c1994826449@nixpkgs.nixlore.dev>
In-Reply-To: <293312@nixpkgs.nixlore.dev>
References: <293312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293312#issuecomment-1994826449
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> my argument here is that if we find those packages we also need to remove them from nixpkgs.

No. We do not as a general rule need to remove building, working packages where the upstream source happened to have gone MIA. Especially not if a substitute is likely to come up within a month or so and doubly enjoyed so if it's used by thousands.

We should create issues on them, ping maintainers, mark them as problematic etc. because a fetchable upstream is obviously something we want but removal without notice is not an appropriate action for any such package.

> 1. Nix allows pinning a rev of Nixpkgs. I see no problem here.

You cannot use graphical applications from revisions other than your system revision without terrible hacks. This is not an option for users and you should not be recommending it without mentioning that major gotcha.

> Nix is, primarily, a source-based package manager. It makes few to no sense to keep a buildscript for a source that does not exist anymore.

For anyone who can use cache.nixos.org, it does indeed exist. If that went away too, then I'd start considering touching the package at all. Even in that case removal without notice is not the appropriate action for a widely used package but marking the source as broken and/or looking for a mirror.

> You yourself gave the example of packages that can't be cached. Then we have exceptions to deal.

I do not understand what this sentence is trying to say.

> The upstream does not exist anymore, and keeping an expression for it makes few to no sense.

Even if this was valid (which it is not, the src is cached), this only concerns the src, not the rest of the drv. While others are preferable of course, `requireFile` is absolutely a valid way to declare a source. This is really not much different.

> Hey, this is an argument for cleaning up the codebase, not an argument for keeping it bit-rotting!

I have yet to see a good argument for how this "cleaning up" is going to help anyone.

Actually dead code that does not build anymore, where the package has no responsive maintainers and/or causes a concrete issue, yeah remove that shit.  
Code that still works (I just built it), has maintainers and does not cause any *concrete* issue whatsoever for anyone? Why in the world would you remove that? Seriously.
