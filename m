From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox: split pgo profile generation into separate drv
Date: Wed, 24 Jan 2024 21:42:04 +0000
Message-ID: <283585.c1908962786@nixpkgs.nixlore.dev>
In-Reply-To: <283585@nixpkgs.nixlore.dev>
References: <283585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283585#issuecomment-1908962786
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if I want this split up into two derivations, given that we want only one final output, and the other one is essentially intermediate garbage.

Splitting them up would make more sense, if we could e.g. reuse the first build result more than once. But we can't, since most if not all changes will affect both derivations.
