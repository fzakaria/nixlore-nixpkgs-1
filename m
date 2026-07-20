From: "Atemo-C" <Atemo-C@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/qt: `qt.platformTheme = "gtk2";` breaks qt6 programs (`pcmanfm-qt`, `telegram-desktop` and `keepassxc`) in a pure wayland environment
Date: Mon, 20 Jul 2026 00:34:18 +0000
Message-ID: <342115.c5017926786@nixpkgs.nixlore.dev>
In-Reply-To: <342115@nixpkgs.nixlore.dev>
References: <342115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342115#issuecomment-5017926786
X-GitHub-Login: Atemo-C
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Greetings again! I am here to inform that I have temporarily worked around the only package affecting me, being Fedora's Media Writer utility (`pkgs.mediawriter`), by wrapping it with environment variables that force it to set `QT_QPA_PLATFORMTHEME` to `gtk3` and to unset `QT_STYLE_OVERRIDE`.

I am unsure if my way is a good way to do it, but the program now launches without a fuss, and for me, that is sufficient.

https://github.com/Atemo-C/NixOS-configuration/blob/main/programs/accessories.nix#L17

The compilation time for it is mere seconds on my Ryzen 7 9850X3D, but it may take a bit longer on other systems. The compilation time, obviously, depends on just how big the software is, too.

Anyway, this is not ideal, but it works. I will stay subscribed to this issue in case any new developments occur. Cheers!
