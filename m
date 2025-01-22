From: "paumr" <paumr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin-media-player: fix StartupWMClass/icon
Date: Wed, 22 Jan 2025 23:00:10 +0000
Message-ID: <373539.c2608439752@nixpkgs.nixlore.dev>
In-Reply-To: <373539@nixpkgs.nixlore.dev>
References: <373539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373539#issuecomment-2608439752
X-GitHub-Login: paumr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice! Thanks for looking into it!

I took a brief look into it, but sadly I did not figure out the cause. Also, sorry for the delayed response, I'm currently on quite a tight schedule. Once my calendar is more relaxed I can give it another try - unless you find it first ;) .


I tried to reproduce your issue and noticed:
- your issue is reproducible on gnome
- your issue is NOT reproducible on cinnamon (uses X11)

Additional notes:
- both (gnome and cinnamon) use `gio` to handle desktop entries
- this is where the window-icon is set: https://github.com/jellyfin/jellyfin-media-player/blob/a3909e78260430d541d6ce960b764121684c67aa/src/main.cpp#L180
  - what I find curios is, that I could not find the fallback-icon :/images/icon.png in the repo/build-product. Maybe this is something to investigate?
- this is how the window-icon is set: https://github.com/qt/qtbase/blob/8ad94db938533e1b7a96f9baddffbcdbae6909d3/src/gui/kernel/qguiapplication.cpp#L3555
