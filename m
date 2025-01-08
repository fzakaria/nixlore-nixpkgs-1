From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: limo: certain icons are missing
Date: Wed, 08 Jan 2025 22:13:23 +0000
Message-ID: <365287.c2578773470@nixpkgs.nixlore.dev>
In-Reply-To: <365287@nixpkgs.nixlore.dev>
References: <365287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365287#issuecomment-2578773470
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did you check the value of that variable?

It's unset on my system.

Setting it to `gtk2` or `gtk3` seems to make no difference either...
```
$ NIXPKGS_ALLOW_UNFREE=1 nix run nixpkgs#limo --impure
error: unable to execute '/nix/store/l2j2jqp86ih3i7270bsvqpdawsagb0ls-limo-1.0.10/bin/Limo': No such file or directory

$ NIXPKGS_ALLOW_UNFREE=1 nix shell nixpkgs#limo --impure

$ QT_QPA_PLATFORMTHEM=gtk2 limo
Warning: Ignoring XDG_SESSION_TYPE=wayland on Gnome. Use QT_QPA_PLATFORM=wayland to run on Wayland anyway.

$ QT_QPA_PLATFORMTHEM=gtk3 limo
Warning: Ignoring XDG_SESSION_TYPE=wayland on Gnome. Use QT_QPA_PLATFORM=wayland to run on Wayland anyway.
```

Note that _one or two_ icons do show, but those ones showed up before anyway. They look like hicolor icons to my eye, but I could be wrong.

(also just discovered `meta.mainProgram` has a typo, so `nix run` doesn't work :sweat_smile:
