From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] llvmPackages_12: build from monorepo source
Date: Tue, 15 Oct 2024 16:09:53 +0000
Message-ID: <348568.c2414446137@nixpkgs.nixlore.dev>
In-Reply-To: <348568@nixpkgs.nixlore.dev>
References: <348568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348568#issuecomment-2414446137
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Interestingly, before my PR, compilation fails later, in compiler-rt-libc. That error is also a mystery to me.

Darwin needed to use `buildLlvmPackages.clangWithLibcAndBasicRtAndLibcxx`, which it wasn’t before in the separate derivation. It does in the common one.

> Any ideas about the followng error (staging, aarch64-darwin, llvmPackages_12.libcxx)?

Its test for a working C++ compiler appears to be trying to link libc++ even though libcxx is building with `buildLlvmPackages.clangWithLibcAndBasicRt`, which does not have libc++. Before the derivations were unified, libcxx on Darwin was built with a standard stdenv that has libc++.

Does it build if you deaddine `"-DCMAKE_CXX_COMPILER_WORKS=ON"` to `cmakeFlags` on Darwin for libcxx-12?
