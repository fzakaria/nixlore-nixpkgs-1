From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adguardhome: 0.107.51 -> 0.107.52
Date: Thu, 18 Jul 2024 20:33:51 +0000
Message-ID: <325186.c2237516443@nixpkgs.nixlore.dev>
In-Reply-To: <325186@nixpkgs.nixlore.dev>
References: <325186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325186#issuecomment-2237516443
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weirdly, after this update, my daemon no longer starts, it simply exits without details:
```
systemd[1]: adguardhome.service: Scheduled restart job, restart counter is at 21.
systemd[1]: Starting AdGuard Home: Network-level blocker...
systemd[1]: Started AdGuard Home: Network-level blocker.
systemd[1]: adguardhome.service: Main process exited, code=exited, status=1/FAILURE
```

Downgraded and saw this interesting gain in size (newer binary is 2MB smaller):
```
adguardhome: 0.107.52 → 0.107.51, +1663.9 KiB
```

EDIT: Newer binary is capable of verifying my config-file without errors.
