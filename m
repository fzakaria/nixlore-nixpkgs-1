From: "chaorace" <chaorace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 32-bit Source games do not launch properly
Date: Sat, 16 Dec 2023 07:16:35 +0000
Message-ID: <271483.c1858746733@nixpkgs.nixlore.dev>
In-Reply-To: <271483@nixpkgs.nixlore.dev>
References: <271483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271483#issuecomment-1858746733
X-GitHub-Login: chaorace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sad, I tried this and I can't manage to make it work, I have checked with `steam-run ldconfig -p` if the libraries got overridden and yeah, I can see `libtcmalloc_minimal.so` exist but TF2 still crashes

Hmm... are you using a Wayland environment? If so, try forcing x11 SDL with the following launch option in the Steam TF2 settings: `SDL_VIDEODRIVER=x11 %command%`. TF2's vendored version of SDL at `bin/libSDL2-2.0.so.0` is known to be fairly busted at the moment.

If you're still having issues after trying that, then perhaps it's a driver issue? Earlier this year, NVIDIA introduced a crash starting in driver version `525.60.11` (Nov. 2022)  which was patched starting with driver `530.41.03` (April 2023).

If you've verified that's not the issue, are you sure if it's truly crashing every single time? In my experience, the client is super flakey during launch, but can be brute-forced if you retry enough times (*5-10 times*).
