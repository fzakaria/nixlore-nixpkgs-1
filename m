From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faugus-launcher: init at 1.9.6
Date: Tue, 29 Apr 2025 01:44:34 +0000
Message-ID: <402220.c2837206877@nixpkgs.nixlore.dev>
In-Reply-To: <402220@nixpkgs.nixlore.dev>
References: <402220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402220#issuecomment-2837206877
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The workaround is to already have a version of Proton installed and select it.

Yeah, that works.  I should clarify that `umu` does indeed work for manually added games, but doing a new -> Battle.net/etc. with umu fails. GE-Proton runner works fine in all cases.

I guess I should also specify I'm using an overlay from the upstream flake of `umu-launcher`. Dunno how much that would factor into this.

`UMU-Proton Latest` with a manually added game/non-Battle.net working:
```
WINEPREFIX="/home/keenan/Games/faugus" GAMEID=test "/nix/store/08yfm3hhgx85gnm2kl7x7i2awihfgca2-umu-launcher-1.2.6/bin/umu-run" "/home/keenan/Games/ms-solitaire/sol.exe"
Using UMU-Proton Latest
PROTONFIXES_DISABLE=1 WINEPREFIX="/home/keenan/Games/faugus" GAMEID=test "/nix/store/08yfm3hhgx85gnm2kl7x7i2awihfgca2-umu-launcher-1.2.6/bin/umu-run" "/home/keenan/Games/ms-solitaire/sol.exe"
Updating BattlEye...
Done!
Updating Easy Anti-Cheat...
Done!
INFO: umu-launcher version 1.2.6 (3.12.9 (main, Feb  4 2025, 14:38:38) [GCC 14.2.1 20250322])
INFO: steamrt3 is up to date
INFO: UMU-Proton is up to date
pressure-vessel-wrap[87370]: W: Found more than one possible libdrm data directory from provider
pressure-vessel-wrap[87370]: W: "run/opengl-driver-32/share/drirc.d" is unlikely to appear in "/run/host"
pressure-vessel-wrap[87370]: W: "run/opengl-driver/share/drirc.d" is unlikely to appear in "/run/host"
pressure-vessel-wrap[87370]: W: Found more than one possible drirc.d data directory from provider
pressure-vessel-wrap[87370]: W: "run/opengl-driver-32/share/drirc.d" is unlikely to appear in "/run/host"
Proton: Upgrading prefix from None to UMU-Proton-9.0-3.2 (/home/keenan/Games/faugus/)
Proton: /home/keenan/Games/ms-solitaire/sol.exe
Proton: Executable a unix path, launching with /unix option.
wine: using kernel write watches, use_kernel_writewatch 1.
fsync: up and running.
wine: using kernel write watches, use_kernel_writewatch 1.
wine: using kernel write watches, use_kernel_writewatch 1.
wine: using kernel write watches, use_kernel_writewatch 1.
wine: using kernel write watches, use_kernel_writewatch 1.
wine: using kernel write watches, use_kernel_writewatch 1.
wine: using kernel write watches, use_kernel_writewatch 1.
wine: using kernel write watches, use_kernel_writewatch 1.
wine: using kernel write watches, use_kernel_writewatch 1.
Command exited with status: 0
```
