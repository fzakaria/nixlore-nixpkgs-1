From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/top-level/haskell-packages.nix: llvm 12 -> llvm 15
Date: Tue, 04 Feb 2025 15:11:12 +0000
Message-ID: <379039.c2634268110@nixpkgs.nixlore.dev>
In-Reply-To: <379039@nixpkgs.nixlore.dev>
References: <379039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379039#issuecomment-2634268110
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

shellcheck uses GHC 9.6 which isn't even changed by this PR. Also note that LLVM isn't necessarily used on many platforms. Most notable use of the LLVM backend is aarch64 for GHC < 9.2. The problem is that regressions will likely occur in edge cases for which we don't have CI coverage (e.g. cross compilation to platforms that don't have native code generation (NCG) in GHC and there isn't even full CI coverage for e.g. GHC 8.10.7 aarch64).

I suspect we'll have to review the upstream code gen backend changes for LLVM between GHC versions to figure out whether it is feasible. I unfortunately don't have time for that particular adventure at the moment. (Already making extremely slow progress on #371032 which is arguably higher priority at the moment.)
