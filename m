From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Opt-in for running `installCheckPhase` on cross builds
Date: Sun, 21 Jan 2024 20:28:28 +0000
Message-ID: <273110.c1902752878@nixpkgs.nixlore.dev>
In-Reply-To: <273110@nixpkgs.nixlore.dev>
References: <273110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273110#issuecomment-1902752878
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> which is (drum roll...):
> 
> > the `installCheckPhase`

Not always but I suppose `distPhase` and/or custom `phases` sequences are quite rare, and probably not hard to get users to switch to an alternative.

> EBEB = IFD

"IFD" sucks, but next thing you know, people start using RFR: Read From Realisation.
Can we please use IFD until an actual RFC _main_ text establishes a new term to agree on?

> So you really need a snapshot of `$NIX_BUILD_TOP` at the end of the `buildPhase`.

This is going to be a new source of impurities, as well as errors. Nix scans its outputs for references to the build directory. I think it's questionable whether it should, but fact is that it currently does, fwiw.
