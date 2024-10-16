From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] llvmPackages_12: build from monorepo source
Date: Wed, 16 Oct 2024 10:49:51 +0000
Message-ID: <348568.c2416448459@nixpkgs.nixlore.dev>
In-Reply-To: <348568@nixpkgs.nixlore.dev>
References: <348568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348568#issuecomment-2416448459
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does it build if you deaddine `"-DCMAKE_CXX_COMPILER_WORKS=ON"` to `cmakeFlags` on Darwin for libcxx-12?

Yes, that work and makes sense. What confuses me is that the same appears to be needed for libunwind as well which uses `clangWithLibcAndBasicRt` both before and after the change. I suppose this is from `libcxx` CMake files being pulled in…
