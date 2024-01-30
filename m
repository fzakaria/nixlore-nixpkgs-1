From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] magma: general fixups
Date: Tue, 30 Jan 2024 18:35:22 +0000
Message-ID: <283777.c1917659389@nixpkgs.nixlore.dev>
In-Reply-To: <283777@nixpkgs.nixlore.dev>
References: <283777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283777#issuecomment-1917659389
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like the `magma-hip` version is having some trouble at the install phase.

Well that's not good -- I'll see if I can figure out what's happening.

> Should `install -Dm755 ../testing/run_{tests,summarize}.py -t "$test/bin/"` be `install -Dm755 ./testing/run_{tests,summarize}.py -t "$test/bin/"`?

`../testing` is correct as CMake doesn't copy the python scripts to the build directory, so we have to retrieve them from the source directory (thus going up one level). I added a note in a comment to make that more clear.

EDIT: I think I found the install failure with ROCm -- Magma doesn't produce any tests for sparse solvers (maybe it doesn't support sparsity with ROCm yet?) and so the install command wasn't receiving any files as an argument because the shell glob didn't match any files :(

EDIT2: Should be fixed in the latest. @Madouura would you mind trying again?
