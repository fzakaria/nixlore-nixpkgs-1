From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresql{12,13}Packages.pg_safeupdate: 1.5 -> 1.4
Date: Sat, 13 Apr 2024 16:47:29 +0000
Message-ID: <299136.c2053698991@nixpkgs.nixlore.dev>
In-Reply-To: <299136@nixpkgs.nixlore.dev>
References: <299136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299136#issuecomment-2053698991
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> True. But I don't think "marking an extension as broken, just because it's easier" is a good way to deal with that bad hand.

Generally, I disagree: if the maintainer power is insufficient (and well, nobody except me replied here so far), that's a perfectly fine approach.

> At least if you agree to keep v1.4 for PG12/13.

I might've missed a few things I wanted to reply on, but: I reviewed the diff from 1.4..1.5 on my own and it's in fact just removal, so I'm fine with merging this patch.

However this is not a precedent for anything: here the case is literally that 1.5 is a 1.4, but without support for older versions, so I'm fine with it.

Nobody stepped up here so far, so I'm making that call here as co-maintainer of the subsystem, but generally this is something the package maintainer needs to decide I think.

> Unrelated to postgresql - what is the general policy on unmaintained packages in nixpkgs? My understanding is that they can be removed at some point, but don't really need to be. Of course if a package has a critical security issue and is not maintained, then it makes sense to remove it. But that would be the exception and not the rule, I guess.

Assuming you mean that upstream is unmaintained: usually it will be thrown out as soon as it starts to cause issues / it starts to become an issue from a security perspective. However, a lot of stuff - just like this PR - are case-by-case decisions, so there's no real policy so far.

For versioned stuff such as php/nodejs/python/linux kernel, EOL versions are dropped pretty quickly after upstream maintenance is dropped (however an OS kernel or scripting languages have a relatively high attack surface, so we're especially strict there). OTOH we're generally trying to provide a package set that works as a whole as opposed to a collection of software packaged in various versions.

Generally, I wouldn't count on nixpkgs in this regard if I have unmaintained OSS software in my stack (even if that just means that I write an overlay where I maintain the derivation on my own). Big YMMV though.

---

A final note: I'm realizing that I'm trying to write down a ruleset here for that kind of problem, but this is not the intention of my comment (not even reasonable in this setting). Above are a few useful rules. The key takeaway is that when you start needing older versions or old software, be prepared to maintain your own overlays. This case is an exception where we can trivially make the live of a few downstream users (you in this case) easier without any downsides.
