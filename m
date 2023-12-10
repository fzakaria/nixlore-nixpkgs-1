From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rofimoji: 6.1.0 -> 6.2.0
Date: Sun, 10 Dec 2023 15:59:41 +0000
Message-ID: <270460.c1849003775@nixpkgs.nixlore.dev>
In-Reply-To: <270460@nixpkgs.nixlore.dev>
References: <270460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270460#issuecomment-1849003775
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why was `with lib;` removed? This seems a superfluous change for a standard version-bump.

IMO `with` should only be used when doing stuff like `with lib.maintainers` because everything in the following array will be a part of `lib.maintainers`. Otherwise, I use the longer way to access it, so that it's exactly clear where names are used from.

I can change it back if it's not needed.

> I vaguely recall `rev = "refs/tags/${version}"` being a workaround for a bug. If the bug is fixed and `rev = version;` works, that is a good change.

Related PR: https://github.com/NixOS/nixpkgs/pull/182029
In that PR, the automation was somehow triggered to use the GitHub tag instead of the GitHub release. In this case `refs/tags/version` and `version` point to the same commit, so it doesn't matter which is used.
