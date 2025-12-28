From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clang-tools: Improve wrapper script, add tests
Date: Sun, 28 Dec 2025 12:08:22 +0000
Message-ID: <354755.r3614655746@nixpkgs.nixlore.dev>
In-Reply-To: <354755@nixpkgs.nixlore.dev>
References: <354755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354755#pullrequestreview-3614655746
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not a clang user, but I came after the "PRs in distress post", so I cannot review the changes to `wrapper` script and I haven't read thoroughly the comments. However these are my 2 cents:

It could be easier to review this if the changes were a bit more decoupled to these commits:

1. `clang-tools: use finalAttrs`
2. `clang-tools: add passthru.tests`
3. `clang-tools: improve wrapper script & installPhase`

In the 1st commit, I'd also remove the usage of `${finalAttrs.unwrapped}` and the `unwrapped` argument to `mkDerivation`, in favor of simply `${clang-unwrapped}` - it will be easier to figure out how to override it by looking at the expression.
