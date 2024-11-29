From: "mexisme" <mexisme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-us can't find xdg-desktop-portal
Date: Fri, 29 Nov 2024 10:07:19 +0000
Message-ID: <359533.c2507481217@nixpkgs.nixlore.dev>
In-Reply-To: <359533@nixpkgs.nixlore.dev>
References: <359533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359533#issuecomment-2507481217
X-GitHub-Login: mexisme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've installed it through Flathub, but it still uses XWayland and the screen sharing is a bit flaky.
> Could you share some more details about how you configured it?

TBQH, I didn't really do anything special.

However, it seems like it really _wants_ to run under Xwayland;  when I tried to set `xwayland=false` in the `~/.var/app/us.zoom.Zoom/config/zoomus.conf` file (which you could do in earlier versions) it seemed to have trouble opening any windows.

Note: I had fixed this in the past by deleting the `~/.zoom` dir, which basically wipes-out the cached data.

Another note:  Gnome 47 has experimental support for native scaling in Xwayland, by editing the `/org/gnome/mutter/experimental-features` dconf entry and adding `xwayland-native-scaling'` to the list object.
