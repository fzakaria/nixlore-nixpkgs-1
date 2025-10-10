From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] stdenv: pURL implementation
Date: Fri, 10 Oct 2025 13:03:18 +0000
Message-ID: <421125.r3323064745@nixpkgs.nixlore.dev>
In-Reply-To: <421125@nixpkgs.nixlore.dev>
References: <421125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421125#pullrequestreview-3323064745
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> I implemented all of your optimizations in https://github.com/NixOS/nixpkgs/commit/1f173d017207dc039a1c2494fd88c20d757d864c, however the optimizations leads to infinite recursion everywhere, since maintainers self-reference themself in drv.src, so drv.src.rev == drv.version.

This seems very strange, `version` is fixed, so it shouldn't pose a problem for self-references. But if it doesn't work now, we can fix it later (if ever).
