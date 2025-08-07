From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgsStatic.haskellPackages: fix TemplateHaskell
Date: Thu, 07 Aug 2025 10:37:17 +0000
Message-ID: <383165.c3163526891@nixpkgs.nixlore.dev>
In-Reply-To: <383165@nixpkgs.nixlore.dev>
References: <383165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383165#issuecomment-3163526891
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So summarizing:
- The intent is to replace Hadrian with Nix.
- The Nix-based build system for GHC should be split in smaller derivations for the different components.
- These components should *by now* be ready (or close to) to be built separately upstream.
- We expect to need to make changes to GHC via patches, which should be upstreamed later.

Since I can't really tell how much has happened between 9.6 and 9.14 wrt building the components separately and how much the patches we need to do would apply all the way down to GHC 9.6, this raises the question:

Is this path a solution for all Hadrian-based GHCs from 9.6 onwards or will we only be able to implement this for, let's say, GHC 9.14 going forward?

If there is no reasonable expectation that this will work for GHC 9.6 as well, then we *still* need a short-term fix for these versions. That's because the gap between the default GHC version on `haskellPackages` and `pkgsStatic.haskellPackages` is widening with every major stackage bump and the wider the gap is, the less stuff will actually build on `pkgsStatic.haskellPackages` to begin with... which renders the whole thing useless.

From a practical point of view: For PostgREST, which relies on `pkgsStatic.haskellPackages`, it would be quite challenging to jump from GHC 9.4, that we are currently using, all the way to GHC 9.14 just to solve TH in `pkgsStatic`. There's other problems associated with that as well, for example our current approach of building with stack on FreeBSD, where IIRC the latest available version is GHC 9.6 - so they are lagging behind quite a bit. So imho, it's not enough to just skip TH support for all versions from GHC 9.6 to GHC 9.12.
