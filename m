From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Legacy LLVM Version Removal
Date: Wed, 12 Feb 2025 14:02:28 +0000
Message-ID: <305146.c2653801299@nixpkgs.nixlore.dev>
In-Reply-To: <305146@nixpkgs.nixlore.dev>
References: <305146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305146#issuecomment-2653801299
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After https://github.com/NixOS/nixpkgs/pull/379365, bootstrapping GHC >= 9.6 should no longer erroneously pull in LLVM 12 on aarch64. While the binary GHC 9.2.4 still nominally takes LLVM 12 as an input, it is disabled for all architectures we have it packaged for (x86_64, i686, aarch64). This should solve the problem @emilazy was seeing that LLVM 12 regressions immediately caused all of `haskellPackages` to fail for `supportedSystems`.
