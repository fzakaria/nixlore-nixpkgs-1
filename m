From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CI for commit title guidelines adherence
Date: Thu, 18 Jan 2024 10:47:54 +0000
Message-ID: <281573.c1898238247@nixpkgs.nixlore.dev>
In-Reply-To: <281573@nixpkgs.nixlore.dev>
References: <281573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281573#issuecomment-1898238247
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's the reason behind wanting to do this?

To only have one possible way to format commit messages.

The primary thing this avoids is bikeshedding/nitpicking and other noise not actually related to the primary purpose of a given PR.

What prompted me to open this is https://github.com/NixOS/nixpkgs/pull/274248. Fully understandable patterns from both "sides" but it just took way too much back and forth to get the PR into a mergeable state because of this.  
If we had a CI check, the author would have gotten instant feedback and with no confusion whether their commit now has the correct name either as there'd be a clear marker.

Being able to do some automatic analysis is also neat but more of a secondary goal.

Also note that, while such a common format can aid automation, it can also aid humans. E.g. you know there was a commit that changed something about a package for its module a year ago and you need to find that commit again.  
If I saw a commit titled `nixos/pkg: ...` in the package's file's history, that'd be the first I'd look at.  
Yes, tooling could help in some of these cases but having human-interpretable commit messages as a simple fall-back would still be handy even if some of that tooling existed. (I also don't see how there could ever be performant Nix tooling that could help navigate the git history.)

> This seems entirely pointless to me, I can't see a reason to do that.

Also stylistic unification.

I don't actually care which way we're doing it but I only want one of them as it makes things easier to parse at a glance. As one of the authors of RFC 166, I'm sure you understand ;)

I chose lower case simply because it's the predominant style here and also used in other projects such as the Linux kernel.
