From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] MATE 1.28
Date: Sat, 16 Mar 2024 12:53:16 +0000
Message-ID: <289062.c2001978732@nixpkgs.nixlore.dev>
In-Reply-To: <289062@nixpkgs.nixlore.dev>
References: <289062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289062#issuecomment-2001978732
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I think Wayfire will only take care of keybindings configured in `wayfire.ini`, e.g. `Alt` + `Tab`. And applets won't be loaded if `grep -Rnr 'Platforms' /run/current-system/sw/share/mate-panel/applets` [does not contain `Wayland`](https://github.com/mate-desktop/mate-panel/blob/83da4d5e069cb428fd8032f4ab5f2e4642910787/mate-panel/panel-addto.c#L426). I am aware of a few more issues e.g. mate-control-center tells you "mate-settings-daemon not running" sometimes but actually m-s-d [crashes](//github.com/mate-desktop/mate-settings-daemon/issues/412#issuecomment-1962051005) due to trying to interact with x11 (e.g. backtrace points to `gdk_x11_atom_to_xatom_for_display`, or `XQueryExtension`, etc), [not able logout](https://github.com/mate-desktop/mate-wayland-session/issues?q=logout+in%3Atitle+is%3Aissue), [hardcoded autostart items](https://github.com/mate-desktop/mate-wayland-session/blob/964343df2889b764d4794cc61069c018bc8f4dbd/session/mate-wayland-components.sh#L49), etc. Let's hope these gets improved in future releases :shrug:
