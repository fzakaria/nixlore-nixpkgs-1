From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pygame{,-ce}: migrate to sdl2-compat
Date: Sat, 17 May 2025 10:04:54 +0000
Message-ID: <407732.c2888265386@nixpkgs.nixlore.dev>
In-Reply-To: <407732@nixpkgs.nixlore.dev>
References: <407732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407732#issuecomment-2888265386
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tracked it down to https://github.com/libsdl-org/SDL/commit/d78ef58b4bc6eb9a28e91d48e151b682075c9481 so the breaking change between classic and compat is purposeful. I'm surprised we didn't trip on this earlier.

I added the `dummy` workaround to `gym` and `gymnasium` but in the long term the hook you proposed would be ideal. We should also add it to `sdl3` since it's the same story there (note that it uses `SDL_VIDEO_DRIVER` instead of `SDL_VIDEODRIVER`). But that's a separate PR.
