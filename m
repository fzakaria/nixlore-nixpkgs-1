From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] etebase-server: 0.13.1 -> 0.14.2
Date: Tue, 27 Aug 2024 18:21:39 +0000
Message-ID: <336721.c2313229680@nixpkgs.nixlore.dev>
In-Reply-To: <336721@nixpkgs.nixlore.dev>
References: <336721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336721#issuecomment-2313229680
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think @SuperSandro2000 probably has this rule from the [Commit conventions](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions) in mind:
> - If you have commits `pkg-name: oh, forgot to insert whitespace`: squash commits in this case. Use git rebase -i. See [Squashing Commits](https://git-scm.com/book/en/v2/Git-Tools-Rewriting-History#_squashing) for additional information.

Admittedly it is not 100 % clear that it applies here.
I think one of the general ideas is that all commits should build. In our case updating the package without changing the dependency creates a broken build. This could lead to unexpected behavior, e.g. when bisecting to find a different issue later.
