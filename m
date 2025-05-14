From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: teams.sdl needs maintainers
Date: Wed, 14 May 2025 15:36:27 +0000
Message-ID: <405245.c2880697534@nixpkgs.nixlore.dev>
In-Reply-To: <405245@nixpkgs.nixlore.dev>
References: <405245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405245#issuecomment-2880697534
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding #402279, I think we can merge it – I've applied `wait for branch-off` because I've read somewhere that dropping is considered breaking change and shouldn't happen during release preparation, but I think that was incorrect as there were many dropped packages.

I was also looking into getting rid of `SDL2_classic` versions of libraries (not `SDL2_classic` itself, which may still be useful if we notice other regressions later) and packages that need them can just override `SDL2` inside these libs themselves. I've already worked on `pygame` and `pygame-ce`, I'll open PRs soon that will migrate them to compat once 2.32.56 hits master. I haven't looked on `moonlight-qt` yet, was there some other reason for sticking with classic other than `drmSupport` flag? It's on by default in `sdl3` so it shouldn't be needed with compat.

`SDL_audiolib` is unmaintained and only used by `devilutionx` (not newest version at that). I would consider dropping it from maintenance list.

Other than that I think the list looks reasonable.
