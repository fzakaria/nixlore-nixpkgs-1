From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gamescope cannot be used to launch Steam games
Date: Tue, 26 Aug 2025 21:30:55 +0000
Message-ID: <351516.c3225797221@nixpkgs.nixlore.dev>
In-Reply-To: <351516@nixpkgs.nixlore.dev>
References: <351516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351516#issuecomment-3225797221
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This happens specifically when I try to launch a game from steam with the launch arguments `gamescope -- %command%`

> This happens to me too.

Just re-explaining all from above:

1. Nixpkgs' gamescope doesn't like `LD_PRELOAD` with Steam Runtime's libraries. You can bypass this with something like:
```plain
env -u LD_PRELOAD /run/current-system/sw/bin/gamescope -- env LD_PRELOAD="$LD_PRELOAD" %command%
```
2. Inside the Steam Runtime, it won't have binaries from `/run/wrappers` in `PATH`.
3. We have a bubblewrap nested in a bubblewrap (Steam Runtime within Nixpkgs Steam's FHS) so no `cap_sys_nice` for us.
