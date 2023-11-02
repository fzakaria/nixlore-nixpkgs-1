From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: NVCC aarch64 intrinsics are unsupported
Date: Thu, 02 Nov 2023 14:15:37 +0000
Message-ID: <264599.c1790820506@nixpkgs.nixlore.dev>
In-Reply-To: <264599@nixpkgs.nixlore.dev>
References: <264599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264599#issuecomment-1790820506
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 @SomeoneSerge @jonringer after some more research:

- GLIBC bug report about this issue: <https://sourceware.org/bugzilla/show_bug.cgi?id=30909>
- GLIBC patch: <https://patchwork.sourceware.org/project/glibc/patch/20230927141839.57421-1-simon.chopin@canonical.com/>

it's clear that upstream believes compilers should not pretend to implement recent GCC versions if they do not, and does not intend to fix this issue. That's principled and I applaud them for it; however, the fact remains that there's no easy way to patch NVCC because it is a closed source project and relied on heavily in the High Performance Computing (HPC) space.

With your blessing, I'd like to merge this to unblock a number of different issues and restore functionality to the CUDA packages Nixpkgs provides.

I don't share the same concern as the GLIBC maintainers do about bitrot or forgotten fixes because we maintain our patches *alongside* the project, rather than embedding them in the source code. If and when support is added and new versions of NVCC are released for all prior versions of CUDA with a fix, we could revisit this patch.

Is this agreeable?
