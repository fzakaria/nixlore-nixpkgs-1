From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] judy: make build reproducible by removing timestamps from manpages and LC_UUID on macos
Date: Wed, 09 Apr 2025 07:17:20 +0000
Message-ID: <394620.c2788586920@nixpkgs.nixlore.dev>
In-Reply-To: <394620@nixpkgs.nixlore.dev>
References: <394620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394620#issuecomment-2788586920
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I feel like that would break a lot of existing uses of placeholder that use it to decide where to store things.

It would only break rebuilds, though, right? Regular builds don't seem to have that difference. But I guess it might be too invasive.

> A more realistic solution might be to change the way `--rebuild` works: (...) if we build it once in the incorrect path, move that one out of the way, and then build it a second time in the same incorrect path, that should correctly test whether or not a build is reproducible (even though it won't necessarily reproduce the same output as the regular derivation).

That would no longer allow comparing your local (re)build with an 'original' from elsewhere (such as Hydra), which is one of the most important use cases for this feature.
