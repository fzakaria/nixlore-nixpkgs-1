From: "danielbarter" <danielbarter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: sbsigntool aarch64 cross
Date: Fri, 29 Mar 2024 20:20:15 +0000
Message-ID: <300071.c2027699314@nixpkgs.nixlore.dev>
In-Reply-To: <300071@nixpkgs.nixlore.dev>
References: <300071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300071#issuecomment-2027699314
X-GitHub-Login: danielbarter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sbsigntools upstream: https://git.kernel.org/pub/scm/linux/kernel/git/jejb/sbsigntools.git/tree/
ccan upstream: https://git.ozlabs.org/?p=ccan

The core issue here is that during configure time, ccan is fetched, and some executables are compiled and run to configure it. The problem is that for cross, said executables are for the host platform. We could run them in an emulator, but it feels like a pretty big hack (as apposed to say, running tests in an emulator).

The real solution is to either
1. have sbsigntools vendor the C files from ccan, which seems to be how ccan is designed to be used
2. have ccan be a stand alone package, compiled to a shared library, and then have sbsigntools link against it.

Neither of these changes seem realistic, given that upstream is maintained by a single person, through an extremely low volume mailing list. 

Since sbsigntools is now a dependency of even the smallest cross compiled aarch64 iso, we probably need to figure out a solution before next major release.
