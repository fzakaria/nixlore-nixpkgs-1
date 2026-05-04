From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hyperscan: replace with `vectorscan`
Date: Mon, 04 May 2026 22:59:17 +0000
Message-ID: <310772.c4375127138@nixpkgs.nixlore.dev>
In-Reply-To: <310772@nixpkgs.nixlore.dev>
References: <310772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310772#issuecomment-4375127138
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding support for chimera seems non trivial.

A proper solution would probably include:

1. finding out what upstream means by "too much deep magic for shared libs" (see [conditions](https://github.com/VectorCamp/vectorscan/blob/5b9c4e5678fb4e5669ec7f436ff84e5e88b4e84b/CMakeLists.txt#L211-L214))
2. fixing that upstream
3. in nixpkgs: version bump and just dynamicly link against the pcre already in nixpkgs 

As far as I can tell the only user of `python3Packages.hyperscan` is `babeldoc` (AI document translation tool).

I don't see myself investing that much effort for 2 packages that I'm not particularly interested in.
Can't we just drop them?
