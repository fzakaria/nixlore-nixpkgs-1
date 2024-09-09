From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/renovate: set service type to simple
Date: Mon, 09 Sep 2024 06:38:27 +0000
Message-ID: <334557.c2337250270@nixpkgs.nixlore.dev>
In-Reply-To: <334557@nixpkgs.nixlore.dev>
References: <334557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334557#issuecomment-2337250270
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> for this program, `Type=oneshot` seems the correct one

We are not making use of `Type=oneshot`'s `RemainAfterExit` feature so we should just use `Type=simple`.
`Type=oneshot` is great if you are setting something up, remaining `active` after being done setting up and then undoing changes once the unit has been requested to stop.

Please note that Renovate can run several minutes if not tens of minutes, so if it's stuck in `activating` for all of that time, it may confuse users.

> citation needed :)

Sadly systemd's manual does not make recommendations in this regard. But we can definitely look at prior precedent:

- `services.borgbackup.jobs.*` use `Type=simple` as backups can take minutes if not hours
- `services.zfs.autoScrub.enable` uses `Type=simple`
- `networking.wireguard` uses `Type=oneshot` as it runs commands that set up the network interfaces
