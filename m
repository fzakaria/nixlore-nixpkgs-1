From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fcitx5: missing candidate preview popup in non-posix shells
Date: Sat, 31 Aug 2024 09:05:36 +0000
Message-ID: <337249.c2322836123@nixpkgs.nixlore.dev>
In-Reply-To: <337249@nixpkgs.nixlore.dev>
References: <337249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337249#issuecomment-2322836123
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some testing it seems to be related to using a non-posix compliant login shell (like `nushell` or `ion`).
I have setup a flake to reproduce this.
`nixos-rebuild build-vm --flake "github:zimward/fcitx5-repro#repro"`
One thing i already spotted is that `fcitx5` sets the `QT_PLUGIN_PATH` environment variable on posix shells but not in non-posix shells.
It is therefore probably not related to sway in particular.
