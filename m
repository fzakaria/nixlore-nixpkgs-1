From: "Rhys-T" <Rhys-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] noBrokenSymlinks: check for unreadable symlinks
Date: Fri, 21 Feb 2025 23:52:39 +0000
Message-ID: <380683.c2675838423@nixpkgs.nixlore.dev>
In-Reply-To: <380683@nixpkgs.nixlore.dev>
References: <380683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380683#issuecomment-2675838423
X-GitHub-Login: Rhys-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got it. Just wanted to check - it felt weird to be sending a PR that caused that many rebuilds without even having tested it, especially when a lot of those rebuilds weren't actually accomplishing anything.

> I’m not aware of a way you’d be able to avoid making a copy of it for the non-Linux case

The closest thing I can come up with would be to leave `no-broken-symlinks.sh` only counting dangling/reflexive links, and add a similar `no-unreadable-symlinks.sh` hook to `stdenv` on only the affected platforms… but wait: that _still_ requires rebuilding on Linux, because `no-broken-symlinks.sh` still has to be fixed to make it skip any links it can't read instead of dying. So never mind, I guess.
