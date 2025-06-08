From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: only use zerocallusedregs on gcc11+ x86, aarch64
Date: Sun, 08 Jun 2025 09:51:23 +0000
Message-ID: <377690.r2908320992@nixpkgs.nixlore.dev>
In-Reply-To: <377690@nixpkgs.nixlore.dev>
References: <377690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377690#pullrequestreview-2908320992
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Just going to put my above objections to this on the record lest someone see the above approval and reach for the merge button. This goes too far and disables `zerocallusedregs` for platforms it seems to work fine on.

*Possibly* we should explicitly disable it for some targets it's known not to work for, but TBH I don't think people should be using wrapped compilers for embedded targets anyway. `cc-wrapper` makes a lot of assumptions that it's building something for running on a general-purpose os and it's a bit of an accident that it works at all for embedded targets.

See also the rat's nest of issues around #323869 which exposed a bunch of places in nixpkgs that were using wrapped compilers to build GPU kernels, BPF filters etc.
