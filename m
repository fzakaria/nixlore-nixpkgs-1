From: "ana-rchy" <ana-rchy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gamescope cannot be used to launch Steam games
Date: Mon, 09 Nov 2026 06:43:02 +0000
Message-ID: <351516.c6733993587@nixpkgs.nixlore.dev>
In-Reply-To: <351516@nixpkgs.nixlore.dev>
References: <351516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351516#issuecomment-6733993587
X-GitHub-Login: ana-rchy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > [gamescope] [Error] wlserver: [xwayland/sockets.c:47] Failed to bind socket @/tmp/.X11-unix/X0: Address already in use
> 
> This seems unrelated to this issue specifically. I'd wager a config bug on your end.
> 
> For the record, the only issue remaining should be that gamescope doesn't work when launched from steam if you set `capSysNice = true`.
> 
> This is because steam runs inside an fhswrapper, which results in an unprivileged cgroup that isn't permitted to execute setuid binaries (such as a `capSysNice`d gamescope). In theory, [that is already accounted for](https://github.com/NixOS/nixpkgs/blob/nixos-25.05/nixos/modules/programs/steam.nix#L85), but doesn't work in practice for whatever reason. Maybe we just need to drop the `gamescopeSession.enable` requirement?
> 
> You can set `capSysNice = false` and it should work; If it doesn't go to the discourse.
> 
> I don't think this is at all related to any upstream bugs, definitely not [ValveSoftware/gamescope#2313](https://github.com/ValveSoftware/gamescope/pull/2313) - that issue describes basically the exact opposite of what is broken here.

this *is* with `capSysNice = false`. i dont know what would be wrong with my config but feel free to look at it [here](https://codeberg.org/ana_rchy/nixos-config)

i can try use `steam.gamescopeSession.enable = true` (or just run steam under gamescope manually, that seems to work) but its not an ideal solution
