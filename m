From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_networkmanager:_1.46.0_=E2=86=92_1.48.0?=
Date: Mon, 03 Jun 2024 11:21:28 +0000
Message-ID: <316417.r2093547724@nixpkgs.nixlore.dev>
In-Reply-To: <316417@nixpkgs.nixlore.dev>
References: <316417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316417#pullrequestreview-2093547724
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

deployed to a variety of machines, covering the following scenarios:
- ethernet + wifi desktop
- wifi-only laptop
- wifi + cellular modem (pinephone)
- ethernet-only headless server

my relevant networking config is
```nix
systemd.network.enable = true;
networking.useNetworkd = true;
networking.networkmanager.enable = true;
```

the server uses `networking.networkmanager.settings.main.dns = "systemd-resolved"`, while the others set that to `"none"` and manage their own DNS with custom `NetworkManager-dispatcher` scripts. each host also has various wireguard tunnels configured via `systemd.network` -- not NetworkManager's responsibility, rather good to see it's not interfering with them :)

i mention all that because there are a _lot_ of interactions in this area. i didn't test any desktop interactions beyond sway + nmcli + firefox/epiphany, but i wouldn't be concerned there so long as everything compiles.

also, if you'd like to test NM next time without having to recompile everything take a look at [this PR](https://github.com/NixOS/nixpkgs/pull/316824) :)

Reviewed-by: uninsane <uninsane@users.noreply.github.com>
