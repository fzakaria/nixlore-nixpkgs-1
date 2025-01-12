From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [release-24.11] treewide: migrate fetchgit rev = "refs/tags/..." to tag
Date: Sun, 12 Jan 2025 21:58:46 +0000
Message-ID: <373256.c2585932321@nixpkgs.nixlore.dev>
In-Reply-To: <373256@nixpkgs.nixlore.dev>
References: <373256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373256#issuecomment-2585932321
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am not looking forward to all the merge conflicts this will create on my stable fork that I then have to fix.

I don't think internal code organisation is part of the stable interface. I also don't think we should care about other people's forks to begin with; whether stable channel or not.

Additionally the reason why this is even backported is because this would otherwise be a diff to unstable where it matters most (version info), making backports a pain for everyone because cherry-picks cause conflicts. If this wasn't the case, I wouldn't advocate for backporting this either.

> as previously demonstrated this caused a bunch of regressions

All things considered, those were pretty minor, relied on questionable interfaces and were trivial to fix. Finding those is also part of the reason we have the unstable channel. All the ones found so far are also included here AFAICT.

> I am pretty sure that others will happen on stable and for someone not super deep into nixpkgs they are not easily fixable.

Those are going to be extremely fringe at this point. I'd like to avoid those too for stable but the question is always: at what cost?

I find the cost of not having automated backports for thousands of packages for the next 5 months too high to pay and would rather risk breaking extremely fringe usages of things that (IMHO) never should have been depended upon.

You could of course convince me by volunteering to do the backports yourself and resolve conflicts manually but I doubt you want that.
