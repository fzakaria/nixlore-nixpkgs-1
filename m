From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sonarr: 3.0.10.1567 -> 4.0.0.748
Date: Mon, 01 Jan 2024 17:32:38 +0000
Message-ID: <278050.c1873412025@nixpkgs.nixlore.dev>
In-Reply-To: <278050@nixpkgs.nixlore.dev>
References: <278050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278050#issuecomment-1873412025
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've force-pushed a couple of changes trying to get this to run on my `aarch64-linux` machine, but no success so far. Launching with `mono` reported that the executable was not a valid assembly, but launching the `Sonarr` executable directly doesn't work either because it's dynamically linked:
```
Jan 01 16:23:24 media NzbDrone[397086]: Could not start dynamically linked executable: /nix/store/kppfskw8fwm6gsdhj594lla9vnnmnaii-sonarr-4.0.0.748/bin/Sonarr
Jan 01 16:23:24 media NzbDrone[397086]: NixOS cannot run dynamically linked executables intended for generic
Jan 01 16:23:24 media NzbDrone[397086]: linux environments out of the box. For more information, see:
Jan 01 16:23:24 media NzbDrone[397086]: https://nix.dev/permalink/stub-ld
```
In an ideal world we'd just build from source, but that started to feel painful. I pushed my changes [to a branch](https://github.com/NixOS/nixpkgs/compare/master...purcell:sonarr-build-from-source) in case anyone is interested.
