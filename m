From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sdl3-image: add option to disable stb and modernize
Date: Tue, 22 Apr 2025 16:29:55 +0000
Message-ID: <400078.c2821868103@nixpkgs.nixlore.dev>
In-Reply-To: <400078@nixpkgs.nixlore.dev>
References: <400078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400078#issuecomment-2821868103
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been playing around with nixpkgs-review-gha macOS runner (aarch64-darwin) and I've noticed the following

- I can't rebuild the `sdl3-image` package from `master`, I get the same error as @pbsds
- Rebuilding `libavif` succeeds but shows error that output differs from the one in hydra cache

Based on these I suspect that there is some impurity in `libavif` package that allows the hydra build of `sdl3-image` to pass but fails in the github runners. The reported darwin failures are most likely not caused by this PR.
