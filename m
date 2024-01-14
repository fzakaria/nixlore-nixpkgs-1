From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] netexec: fix packaging
Date: Sun, 14 Jan 2024 17:47:14 +0000
Message-ID: <279879.c1891016519@nixpkgs.nixlore.dev>
In-Reply-To: <279879@nixpkgs.nixlore.dev>
References: <279879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279879#issuecomment-1891016519
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not a fan of introducing libraries, that upstream hasn't touched in 7–10 years, that also show lack of compat with recent Python and common libraries like pyyaml.

Looking at the https://github.com/Pennyw0rth/NetExec/commit/483dc69a2a7aa8f364adfc46096a8b5114c0a31a when upstream introduced the dependency in `resource`, using https://github.com/RussellLuo/resource was a clear mistake from upstream. They probably were supposed to include https://docs.python.org/3/library/resource.html, that is in stdlib instead.

I just removed https://github.com/RussellLuo/resource, and this removed all those unmaintained dependencies.
