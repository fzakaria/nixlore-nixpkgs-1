From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] veloren: 0.16.0 -> 0.17.0
Date: Sun, 23 Feb 2025 14:26:30 +0000
Message-ID: <368944.r2635609868@nixpkgs.nixlore.dev>
In-Reply-To: <368944@nixpkgs.nixlore.dev>
References: <368944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368944#pullrequestreview-2635609868
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

@GaetanLepage , thanks for the update!
Could you please also fix the `postInstall`, a few `-t` flags are missing, it should read:
```shell
install -Dm644 assets/voxygen/net.veloren.veloren.png -t "$out/share/pixmaps"
install -Dm644 assets/voxygen/net.veloren.veloren.metainfo.xml -t "$out/share/metainfo"
```
Without that, `home-manager` fails to install `veloren` because it expects `$out/share/metainfo` to be a directory, not a file.
