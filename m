From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cgit: drop superfluos git-http-backend
Date: Wed, 07 Aug 2024 16:06:18 +0000
Message-ID: <332977.c2273822429@nixpkgs.nixlore.dev>
In-Reply-To: <332977@nixpkgs.nixlore.dev>
References: <332977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332977#issuecomment-2273822429
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you provide more information as how the latter is broken for you?

NGINX returns 500 with it, 200 without it, no logs are added to error's logs, just the basic to access' logs.

No special sauce applied to cgit as seen on [`git.nix`](https://github.com/PedroHLC/system-setup/blob/0d46f5e994fd7a0736252081b9dc2026bb8ad103/nixos/configurations/vps-lab/servers/git.nix)

And the instance can be viewed in https://lab.pedrohlc.com/git (currently running without `git-http-backend`)

> The NixOS test makes use of it

The only thing that comes to my mind that could present a different result is that it's being used in an aarch64-linux machine.

> I agree that an option could be added to let the user choose which backend variant they wish to use.

This LGTM to have around, but should never have been added implicitly like this.

---

One note: This is a regression. In my shell's history, I can see that I did clone stuff from my git when I first deployed it in 2024-03-07. Haven't cloned since then, so I don't know when the regression started.
