From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Opt-in for running `installCheckPhase` on cross builds
Date: Thu, 18 Jan 2024 14:51:06 +0000
Message-ID: <273110.c1898627434@nixpkgs.nixlore.dev>
In-Reply-To: <273110@nixpkgs.nixlore.dev>
References: <273110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273110#issuecomment-1898627434
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@amjoseph-nixpkgs What is _EBBB_? I've been involved with dynamic derivations, but I haven't yet heard of this term, and can't find it despite some searches.

I don't think this kind of dynamism is needed, but I wouldn't dismiss it either, if it helps some use case or if it's more convenient.
What RFC 92 does not do, is allow you to build that "install check" derivation as part of the `installPhase`; it is less general than `recursive-nix` in that regard.

Something like the `tests` attribute (ie `passthru.tests`) can already run such checks natively in an extra derivation, but two problems remain before such a derivation can be applied at Nixpkgs scale.
- Not convenient enough. Nixpkgs has to
  - facilitate the construction of the test derivation
    - injection of dependencies (more splicing?)
    - invoke a `nativePackages.stdenv.mkDerivation`
    - provide access to the package sources or a copy of the build directory, if any of that is needed
  - still won't be as simple as a normal `installPhase`, so individual packages have to be migrated to support native install checks
- Unclear how the derivation should be wired into Nix invocations. `tests` attribute does not automatically become a build dependency. If it should happen automatically...
  - Could be done today with a "wrapper" derivation, but this is problematic
     - Wrapper is used to break the package -> test -> package cycle. Heavy handed solution that adds complexity and some cost at the store layer.
     - For the final "wrapper" package to match expectations (and not rebuild everything) it has to copy the untested derivation outputs. Need to rewrite self references, multi-output references, etc. Also fragile.
  - Could be tracked in string context to make that happen anyway, and do so concurrently (https://github.com/NixOS/nix/issues/7662).
  - Evaluation performance might be prohibitive anyway
