From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeBinaryWrapper: generate static executables when isStatic
Date: Sat, 15 Mar 2025 13:06:29 +0000
Message-ID: <390021.c2726539074@nixpkgs.nixlore.dev>
In-Reply-To: <390021@nixpkgs.nixlore.dev>
References: <390021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390021#issuecomment-2726539074
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was under the impression that the point of pkgsStatic was for when you want to ship an executable to a non-nix machine and not worry about dependencies.

Yes, in principle I agree.

But shipping a single executable is not always possible, when we're looking at modules. For examples you can't statically link all PostgreSQL extensions *into* `postgres` - that just doesn't work.

That's how my different interpretation developed, where `pkgsStatic` is about "no dynamic *linking*", but "dlopen at run-time" is OK. Granted, this is only *my* interpretation so far, given the lack of feedback in https://github.com/NixOS/nixpkgs/issues/61575#issuecomment-2646471300.

It appears allowing to build dynamic executables in principle would also fix some bad autoconf tests, such as those for PostgreSQL. IIRC, I also observed the exact same failure for GHC when compiling `pkgsCross.x86_64-freebsd.pkgsStatic.haskellPackages.hello`, so there seem to also be cases where just the configure test is broken, but the result afterwards (compiling static executables) is *probably* fine.

Edit: Just confirmed - yes GHC in pkgsStatic for FreeBSD fails the same way during configure.
