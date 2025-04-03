From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jemalloc: keep VERSION in header file
Date: Thu, 03 Apr 2025 10:15:18 +0000
Message-ID: <395689.c2775206486@nixpkgs.nixlore.dev>
In-Reply-To: <395689@nixpkgs.nixlore.dev>
References: <395689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395689#issuecomment-2775206486
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think `leaveDotGit = true` is still a bit risky, incidentally in terms of determinism/reproducibility? #8567

Hrm. I like the proposal in https://github.com/NixOS/nixpkgs/issues/8567#issuecomment-2398540893 of only keeping some deterministic parts of the git metadata (like current rev and commit timestamp?) instead of 'all' of .git. We don't have that yet, though...

> Can't we just add `-O2` explicitly in `NIX_CFLAGS_COMPILE` or something to override the `-O3`, instead of having to patch and rerun autotools?

Possibly, though re-running autotools seems good practice to guard against XZ-like scenario's anyway?
