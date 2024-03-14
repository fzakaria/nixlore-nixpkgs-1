From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Revert "{citra,yuzuPackages}: remove package"
Date: Thu, 14 Mar 2024 06:27:16 +0000
Message-ID: <295587.c1996612483@nixpkgs.nixlore.dev>
In-Reply-To: <295587@nixpkgs.nixlore.dev>
References: <295587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295587#issuecomment-1996612483
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please don't quote a small part what I said out of context. I said that of course we can patch, but this has deeper implications them what you said.

Ah, I had assumed the first part of the sentence was the main point. I'll respond to the latter:

> > Generally who handles those fixes is upstream, but without an upstream who is going to do those? In lack of upstream doing the change (because e.g.: they don't support third-party packaging for example) we can do it ourselves, but generally having the source code available is crucial for those cases and right now we don't (unless you download the code from Hydra, that really is a PITA).

Mirrors exist for it everywhere. Good access to code is obviously desirable (certainly in the long term) but it's not like it's been banished off the face of the earth. If you really need it, it's easy to get. I'd also assume the active maintainers have a local copy anyways. It won't prevent anyone from creating patches.

> Maintenance burden also happens when we do any changes in dependencies that can break because a package depends in an older version of this package.

I have sympathy for this but in this specific case, if yuzu were to actually break because of a dependency, then that would be the time to remove it. (Not without giving its maintainers a chance to resolve the issues themselves of course.)  

It has known problems, nobody could expect outside maintainers to care much about the wellbeing of a package with known issues. We currently don't have the infrastructure for a standardised method of declaring it as such yet but we can still do so in other ways.

What would you think of a comment at the top of the file stating that the package does not have an alive upstream but is kept because it has active users and is subject to removal once it falls into disrepair? Effectively a sort of deprecation notice.

> Point 1 happens all the time considering we are rolling release distro.

It's a subtle distinction but being rolling release does not mean deps become incompatible ways "all the time" but that deps *could* become incompatible at any time rather than at specific times.

It still has to happen in the first place. It could happen at any time but that doesn't mean it's likely to happen short-term. Long-term, I'd agree; I could certainly see Yuzu breaking due to a dep upgrade in a year or two.  
But as mentioned previously, that does not warrant immediate removal; especially not in the current situation where there may be a suitable alternative upstream within a few weeks or months. Let's cross that bridge when we get there.

> Point 2 is irrelevant (Yuzu being the only breakage or part of a bigger breakage is not the issue here, is lacking upstream to help us fixing those issues the actual issue here). Point

Of course no upstream patches would be the underlying cause but the maintenance burden for dep maintainers would only materialise if yuzu was a significant breakage and they were somehow obliged to care about it.  
If you proposed a change to, say, glibc that broke half of our packages including yuzu, I would not for example say that yuzu would be a significant maintenance burden.  
If it only broke yuzu and a couple of effectively dead packages, then I'd agree though I'd still say that dep maintainers shouldn't feel obliged to care about yuzu in that case.

> Point 3 forgets the how: without the source code we will need to download the source from Hydra, without the Git history, to fix the issue in many cases

As mentioned, this is not the case. The git history didn't magically disappear off the internet.

> It is not the only argument, and also is not whatboutism. There are lots of arguments in both this thread and in the removal PR.

I was specifically talking about arguments against the source being MIA somehow being a *critical issue*. Sorry for not making that clear enough.  
I've yet to see an argument that did not boil down to whataboutism. If I missed one, let me know.
