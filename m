From: "HritwikSinghal" <HritwikSinghal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/immich-machine-learning: huggingface-hub permissions error
Date: Mon, 14 Jul 2025 21:01:06 +0000
Message-ID: <418799.c3070976572@nixpkgs.nixlore.dev>
In-Reply-To: <418799@nixpkgs.nixlore.dev>
References: <418799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418799#issuecomment-3070976572
X-GitHub-Login: HritwikSinghal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looking at the strace for `258884` for `EPERM`/`ENOENT` I see that `/var/empty` comes up quite a bit, making me wonder if this could have something to do with the `immich` user's home directory being `/var/empty`?

i was looking at immich-machine-learning logs and found matplotlib error which complained of permission denied on /var/empty and then proceeded to create a dir in /tmp. To mitigate that, i added `MPLCONFIGDIR = "/var/cache/immich"` in the env of immich-machine-learning. Did not solve that issue tho.


>   users.users.immich = {
>     home = "/var/cache/immich";
>   };

This also fixes it for me...
