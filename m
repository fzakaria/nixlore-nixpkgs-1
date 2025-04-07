From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: add `nostrictaliasing` hardening flag support
Date: Mon, 07 Apr 2025 06:34:51 +0000
Message-ID: <396541.c2782169408@nixpkgs.nixlore.dev>
In-Reply-To: <396541@nixpkgs.nixlore.dev>
References: <396541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396541#issuecomment-2782169408
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the idea is that most projects that rely on incorrect aliasing assumptions don't _realize_ they're relying on incorrect aliasing assumptions. But modern compilers assume that all projects are following the standard to the letter, and so there exists the possibility for quiet miscompilation when they accidentally don't.

Are there any CVEs attributed to aliasing rules violations? Linux disables strict aliasing because it broke when GCC introduced support, and Linus feels the C aliasing rules are garbage. That’s why I take issue with citing Linux as an example for using `-fno-strict-aliasing`. It is (or was) broken, and fixing it was a political issue not a technical one.

> I'm wondering about the performance impact of disabling all strict aliasing optimizations. Is there any significant perf loss when enabling this e.g. for SPEC CPU 2006 (or any other benchmark suite)?

I found https://docs.lib.purdue.edu/cgi/viewcontent.cgi?article=1124&context=ecetr doing a search, which suggests some loss, but the paper is pretty old. Things may have changed in the last twenty years.
