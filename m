From: "Hamled" <Hamled@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-us support notice for wayland screensharing - no longer can screenshare.
Date: Tue, 16 Jul 2024 18:49:16 +0000
Message-ID: <322970.c2231600111@nixpkgs.nixlore.dev>
In-Reply-To: <322970@nixpkgs.nixlore.dev>
References: <322970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322970#issuecomment-2231600111
X-GitHub-Login: Hamled
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can try zoom with native wayland, just add `xwayland=false` to `~/.config/zoomus.conf`. If that doesn't work(~share screen broken in my plasma actually~ Zoom will call `/usr/libexec/xdg-desktop-portal` when screenshare in wayland, so you can link the `xdg-desktop-portal` to this location), you can use web version as a workaround.

Is there any good path for handling this hard-coded shell call in the package? Would it need to be run inside a FHS type setup ala `steam-run` or is there something more minimal that could work?

I guess one option, since it is executing `sh -c ...` to run that command, would be to patch the `.zoom` binary and replace `/usr/libexec/xdg-desktop-portal` with a shell variable that gets exported in the wrapper. I don't know how common or acceptable that kind of patching is, though.
