From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] netexec: fix packaging
Date: Sun, 14 Jan 2024 18:03:45 +0000
Message-ID: <279879.c1891020115@nixpkgs.nixlore.dev>
In-Reply-To: <279879@nixpkgs.nixlore.dev>
References: <279879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279879#issuecomment-1891020115
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Not a fan of introducing libraries, that upstream hasn't touched in 7–10 years, that also show lack of compat with recent Python and common libraries like pyyaml.
> 
> Looking at the [Pennyw0rth/NetExec@483dc69](https://github.com/Pennyw0rth/NetExec/commit/483dc69a2a7aa8f364adfc46096a8b5114c0a31a) when upstream introduced the dependency in `resource`, using https://github.com/RussellLuo/resource was a clear mistake from upstream. They probably were supposed to include https://docs.python.org/3/library/resource.html, that is in stdlib instead.
> 
> I just removed https://github.com/RussellLuo/resource, and this removed all those unmaintained dependencies.

BTW, I opened a PR upstream (https://github.com/Pennyw0rth/NetExec/pull/162), but since it doesn't apply cleanly in the current release I will leave the current approach of just removing the deps.

CC @mweinelt, with this change I think all your concerns in this PR should be fixed. Can you re-review?
