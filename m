From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {llvm,triton-llvm}: fix nondeterministic hang
Date: Mon, 24 Mar 2025 21:48:22 +0000
Message-ID: <392651.c2749478493@nixpkgs.nixlore.dev>
In-Reply-To: <392651@nixpkgs.nixlore.dev>
References: <392651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392651#issuecomment-2749478493
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What degree of parallelism are you using? It hangs for me with reasonably high probability (around one in two/three) at 8 cores, and I suspect the more cores the more likely. I haven't tested > 8 since memory becomes the bottleneck.

My system's default of 64 cores, I've been packaging LLVM since 17 released and I've never experienced this issue.

> I noticed this as well. Would disabling the test instead be preferred (`rm llvm/utils/lit/tests/max-failures.py`)? I didn't originally write this PR in this way because I was concerned there may be other flaky tests, but I can disable them as they arise. (It's hard to test because llvm takes a long time to build + would have to build repeatedly to be confident.)

That is the correct approach here, the other thing is it might not be a bad idea to investigate into what exactly triggers this. I've never experienced this natively on aarch64, x86_64, and riscv64.
