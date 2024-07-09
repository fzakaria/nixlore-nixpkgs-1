From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pyexcel-ods, pythonPackages.pyexcel-xls: migrate to pynose, pep517 builder
Date: Tue, 09 Jul 2024 18:17:23 +0000
Message-ID: <325825.c2218361606@nixpkgs.nixlore.dev>
In-Reply-To: <325825@nixpkgs.nixlore.dev>
References: <325825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325825#issuecomment-2218361606
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even if it could be done with only sed (I'm skeptical that it will work that way for non-trivial test suites) it doesn't feel like it scales very well. I'd much rather lean on upstreams to try to fix this more permanently. Otherwise, _every_ package that uses nose needs additional patching, and that patching may need to be updated whenever _any_ of those packages are updated. We can fix Nose once per Python upgrade, for all packages that depend on it.

I took a look and Alpine Linux already has patches for this: https://github.com/alpinelinux/aports/tree/master/community/py3-nose - If I pull in `python-nose-py311.patch` and `python-nose-py312.patch` it seems to fix the breakages. So we don't even really have to do any original work here.

Are you sure patching Nose isn't the better approach?
