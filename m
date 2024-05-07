From: "purepani" <purepani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] pnpm.fetchDeps: init
Date: Tue, 07 May 2024 02:36:24 +0000
Message-ID: <290715.c2097316233@nixpkgs.nixlore.dev>
In-Reply-To: <290715@nixpkgs.nixlore.dev>
References: <290715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290715#issuecomment-2097316233
X-GitHub-Login: purepani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It feels a bit weird to me to use the package installer itself to get deps, even if you pin the package manager. What if there's an security vulnerability in pnpm, for example, and it has to be removed? All the packages are now broken until it's fixed. Of the ecosystems I've dug around in, I can't immediately think of any that fetched dependencies using this technique as well. I'm sure people with more experience can fill in with more reasons, at least if what im saying is correct.

I was thinking of an architecture that would work and I was hoping to try when I had time: python has a fetchPypi function that we could emulate, so I think building of a fetchNpmRegsitry function could be a good idea. The hashes in pnpm, npm, and the old yarn lock give the same has as when you do `fetchurl`, so it wouldn't be tricky for any of those cases to utilize such a function.

In the case of the new yarn-berry, there is some argument in fetchurl that i'm forgetting the name of that lets you preprocess the output of fetchurl, which should let us rezip the yarn package in the same way that yarn does, so it should still be possible to have fetchurl calculate the same hash. This is the only case that's a bit trickier to implement as far as I can tell. 

If we have a fetchNpmRegistry function based on that idea, then basing the rest of the node ecosystem off of that function seems like a good strategy, at least to me.

@winterqt @lilyinstarlight I hate to ping you since you've been busy lately, but what do you think of the approach in this PR of using a pinned pnpm?
