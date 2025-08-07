From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgsStatic.haskellPackages: fix TemplateHaskell
Date: Thu, 07 Aug 2025 14:05:57 +0000
Message-ID: <383165.c3164350494@nixpkgs.nixlore.dev>
In-Reply-To: <383165@nixpkgs.nixlore.dev>
References: <383165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383165#issuecomment-3164350494
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What was the first release where all CPP variables from the RTS came from the RTS configure script rather than top level configure script? I think we can at least get it working back to that version.

Do you mean https://gitlab.haskell.org/ghc/ghc/-/commit/7dfcab2f4bcb7206174ea48857df1883d05e97a2 and the commits before that?

This commit seems to appear for the first time in GHC 9.10, but not GHC 9.8:
- https://gitlab.haskell.org/ghc/ghc/-/commits/ghc-9.8?search=Get+rid+of+all+mention+of+%60mk%2Fconfig.h%60
- https://gitlab.haskell.org/ghc/ghc/-/commits/ghc-9.10?search=Get+rid+of+all+mention+of+%60mk%2Fconfig.h%60

> I would like to do the "right thing" for GHCs going forward before any temporary stop gap for Template Haskell today, otherwise I think we'll just be procrastinating more on getting rid of Hadrian.

I understand that and share it, too. I'd just like to avoid investing time in this... only to have a solution that will still not solve the practical problem that I am actually interested in solving.

That being said, if we can get this working for GHC 9.10, that could be enough (for me). `haskell-updates` is on 9.10 now anyway.

---

I'd still like to hear @sternenseemann's opinion on the whole topic, though.
