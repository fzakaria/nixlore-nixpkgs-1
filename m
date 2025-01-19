From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ucc: CUDA fixups
Date: Sun, 19 Jan 2025 23:34:46 +0000
Message-ID: <369956.c2601068826@nixpkgs.nixlore.dev>
In-Reply-To: <369956@nixpkgs.nixlore.dev>
References: <369956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369956#issuecomment-2601068826
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am still not convinced that using the effectiveStdenv trick is a good solution

👍🏻 It most definitely isn't. A thought that occurred to me just now: what lead us to the `effectiveStdenv` (anti-)pattern is that we were allowing local overrides using `.override { enableCuda = true; }`. The function of this flag correlates with the function of the `stdenv` argument, and it's this entanglement that actually causes the mess.

Maybe `.override { cudaSupport = true; }` should have been `.override { stdenv = cudaStdenv; }` in the first place. All `lib.optionals cudaSupport` should have been `lib.optionals stdenv.isCuda` or `stdenv.isNVCC`. We could remove (move to `stdenv`) all cuda- or hip-related flags, but the easiest way to do that is to make `config.cudaSupport` replace the actual default `stdenv` for all packages, triggering even more rebuilds than we do now.

Accidentally, this would also make it easier to move `config.cudaSupport` into `crossSystem` and introduce a `pkgsCross.cuda`.

That said, I'm uncomfortable with rebuilding the entire package set with the old compiler as opposed to using the old compiler selectively when and only when a derivation uses nvcc. Thoughts? @ConnorBaker @samuela @markuskowa?
