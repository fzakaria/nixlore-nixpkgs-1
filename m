From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wl-gammarelay-rs: init at 0.3.2
Date: Sun, 10 Dec 2023 22:34:06 +0000
Message-ID: <273383.c1849108526@nixpkgs.nixlore.dev>
In-Reply-To: <273383@nixpkgs.nixlore.dev>
References: <273383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273383#issuecomment-1849108526
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My Wayland compositor of choice doesn't implement the interface this needs though, so I can't test functionality.

You could quickly open a nix shell with sway and test it there.

or cage:
```sh
user@tty $ nix run nixpkgs#cage -- -ds alacritty
# ...
user@alacritty $ dbus-update-activation-environment WAYLAND_DISPLAY
user@alacritty $ wl-gammarelay-rs run&
user@alacritty $ wl-gammarelay-rs watch '{t}K {bp}% {g}γ'&
user@alacritty $ busctl --user set-property rs.wl-gammarelay / rs.wl.gammarelay Temperature q 2000
# other rs.wl-gammarelay dbus commands

```
