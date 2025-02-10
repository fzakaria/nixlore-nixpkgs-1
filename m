From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: Stackage LTS 22 -> 23; ghc: 9.6.6 -> 9.8.4
Date: Mon, 10 Feb 2025 21:03:36 +0000
Message-ID: <371032.c2649230257@nixpkgs.nixlore.dev>
In-Reply-To: <371032@nixpkgs.nixlore.dev>
References: <371032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371032#issuecomment-2649230257
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bdesham It's much simple just to jailbreak the package to allow `tls >= 2.0` (https://github.com/NixOS/nixpkgs/pull/371032/commits/69cff7ecd3c5311f4020508d2ea485af4d924063). We use Stackage LTS 23 and find the same solution as stack. I suspect that the constraint problems you were having is related to https://github.com/NixOS/nixpkgs/pull/371032/commits/097f9c5d8824a66fd24cda60f2a7c3947461e310, `req` introduced a bogus constraint which (similarly to your tls constraint) had the intention steering the cabal solver in the right direction, however they inadvertently forbade a perfectly valid install plan (which is used by Stackage LTS 23).
