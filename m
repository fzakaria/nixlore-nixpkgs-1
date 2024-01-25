From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools: add deprecation warning for dead code
Date: Thu, 25 Jan 2024 12:53:28 +0000
Message-ID: <283721.r1843647737@nixpkgs.nixlore.dev>
In-Reply-To: <283721@nixpkgs.nixlore.dev>
References: <283721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283721#pullrequestreview-1843647737
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please put a warning in place first.

> A [sourcegraph search](https://sourcegraph.com/search?q=context:global+repo:%5Egithub%5C.com/NixOS/nixpkgs%24+rev:4a4561ce244c0cea1cb07fd02f176b11f094f570+mergeDrvs&patternType=standard&sm=1) for `mergeDrvs` on that commit shows it wasn't used

This is not at all a sufficient condition. I estimate that most usages of dockerTools are not public.
Instead, I support the removal (after 24.05 branch-off) on the grounds that:

1. It has no tests
2. It has no documentation
3. It is in the wrong place. Its behavior is not even specific to containers.
4. It is wrongly named. It doesn't merge derivations, but directories.

You could mention these items in the warning, in case someone wants to help out and restore a proper version of this function.

> reduce a little bit the maintenance overhead.

It never bothered me, but it would waste the time of someone trying to document it.
