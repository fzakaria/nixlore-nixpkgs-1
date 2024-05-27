From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-24.05] srcOnly: reflink if possible and preserve attributes
Date: Mon, 27 May 2024 11:15:26 +0000
Message-ID: <314935.c2133254721@nixpkgs.nixlore.dev>
In-Reply-To: <314935@nixpkgs.nixlore.dev>
References: <314935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314935#issuecomment-2133254721
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The reflinking seems safe. But couldn’t -p introduce build errors (if it has an effect)? I am uncertain when cp does not preserve mode, but could -p theoretically drop or introduce an executable flag which was expected before?

`cp -pr --reflink=auto` is exactly what `unpackPhase` uses, so I doubt it honestly. `-p` won't drop any executable flags in any case.
