From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgsStatic.haskellPackages: fix TemplateHaskell
Date: Thu, 07 Aug 2025 13:51:38 +0000
Message-ID: <383165.c3164292485@nixpkgs.nixlore.dev>
In-Reply-To: <383165@nixpkgs.nixlore.dev>
References: <383165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383165#issuecomment-3164292485
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We expect to need to make changes to GHC via patches, which should be upstreamed later.

I think we can avoid patches almost entirely, possibly at the cost of fixing things in hacker ways. Any patching would be down for elegance, not to make things work at all.

> Will we only be able to implement this for, let's say, GHC 9.14 going forward?

I think it would be good to start with the latest GHC, but then work backwards. I'm a bit more optimistic that supporting multiple versions will not be so bad. For example, we already have GHC-version-specific overlays, and that's a fine way to deal with the way the runtime libs separation of concerns has changed over time.

What was the first release where all CPP variables from the RTS came from the RTS configure script rather than top level configure script? I think we can at least get it working back to that version.

I would like to do the "right thing" for GHCs going forward before any temporary stop gap for Template Haskell today, otherwise I think we'll just be procrastinating more on getting rid of Hadrian. It's important for me to get over the initial "put something together hurdle" so we get to the point of "iterating on the partially working thing in-tres", which is less cognitively taxing.
